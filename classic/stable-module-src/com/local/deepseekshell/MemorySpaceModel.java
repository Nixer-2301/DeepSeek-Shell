package com.local.deepseekshell;

import org.json.*;
import java.util.*;

/** Local PCA projection and explicit source-backed links. Projection is never evidence of a relation. */
final class MemorySpaceModel {
    static final int[] COLORS={0xff5b8dff,0xffa08cfa,0xff48b8a1,0xffd2a466,0xffdf819e};
    static final class Node {
        final JSONObject memory;final String id,label,wordText,topic;final boolean ai;boolean indexed;float x,y,z;int cluster;
        Node(JSONObject item){memory=item;id=item.optString("id");topic=item.optString("topic");String text=topic.isEmpty()?item.optString("text"):topic;label=text.length()>14?text.substring(0,14)+"…":text;String body=item.optString("text").replace("\r\n","\n").replace('\r','\n').trim();wordText=body.isEmpty()?topic:body;ai="ai".equals(item.optString("source"));}
    }
    static final class Edge {final int from,to;final String predicate,sourceFact;Edge(int f,int t,String p,String s){from=f;to=t;predicate=p;sourceFact=s;}}
    final List<Node> nodes=new ArrayList<>();final List<Edge> edges=new ArrayList<>();int indexed;final List<String> clusters=new ArrayList<>();
    static JSONArray scoped(JSONArray all,String conversation) throws Exception {JSONArray out=new JSONArray();for(int i=0;i<all.length();i++){JSONObject item=all.getJSONObject(i);if(conversation.isEmpty()?!"conversation".equals(item.optString("scope","global")):"conversation".equals(item.optString("scope"))&&conversation.equals(item.optString("conversation")))out.put(new JSONObject(item.toString()));}return out;}
    static MemorySpaceModel build(JSONArray items,Map<String,float[]> vectors) throws Exception {
        MemorySpaceModel out=new MemorySpaceModel();List<float[]> values=new ArrayList<>();List<Integer> indices=new ArrayList<>();int dimensions=0;
        for(int i=0;i<items.length();i++){Node n=new Node(items.getJSONObject(i));out.nodes.add(n);float[] vector=vectors.get(n.id);if(vector!=null&&vector.length>0){if(dimensions==0)dimensions=vector.length;boolean valid=vector.length==dimensions;for(float v:vector)valid&=Float.isFinite(v);if(valid){n.indexed=true;indices.add(i);values.add(vector.clone());}}}
        out.indexed=values.size();if(values.size()>=2){float[][] positions=project(values);for(int i=0;i<positions.length;i++){Node n=out.nodes.get(indices.get(i));n.x=positions[i][0];n.y=positions[i][1];n.z=positions[i][2];}}
        // Non-indexed memories stay on a labeled outer shelf, not a fake semantic cluster.
        int unindexed=0;for(Node n:out.nodes)if(!n.indexed||values.size()<2){double angle=unindexed++*2.3999632297;n.x=(float)Math.cos(angle)*1.12f;n.y=(float)Math.sin(angle)*.85f;n.z=0;}
        out.cluster();out.connect();return out;
    }
    static float[][] project(List<float[]> vectors){
        int count=vectors.size(),d=vectors.get(0).length;float[][] centered=new float[count][d];double[] mean=new double[d];
        for(float[] v:vectors)for(int j=0;j<d;j++)mean[j]+=v[j]/count;
        for(int i=0;i<count;i++)for(int j=0;j<d;j++)centered[i][j]=(float)(vectors.get(i)[j]-mean[j]);
        double[][] axes=new double[3][d];float[][] result=new float[count][3];double max=0;
        for(int a=0;a<3;a++){
            double[] axis=axes[a];for(int j=0;j<d;j++)axis[j]=Math.sin((j+1)*(a+1)*1.618)+Math.cos((j+3)*(a+2)*.73);
            orthogonal(axis,axes,a);normalize(axis);
            for(int iteration=0;iteration<18;iteration++){
                if(Thread.currentThread().isInterrupted())throw new java.util.concurrent.CancellationException();
                double[] next=new double[d];for(float[] row:centered){double score=0;for(int j=0;j<d;j++)score+=row[j]*axis[j];for(int j=0;j<d;j++)next[j]+=row[j]*score;}
                orthogonal(next,axes,a);if(normalize(next)<1e-12)break;axis=next;axes[a]=axis;
            }
            for(int i=0;i<count;i++){double score=0;for(int j=0;j<d;j++)score+=centered[i][j]*axis[j];result[i][a]=(float)score;max=Math.max(max,Math.abs(score));}
        }
        if(max>1e-10)for(float[] p:result)for(int j=0;j<3;j++)p[j]/=max;
        return result;
    }
    private static void orthogonal(double[] axis,double[][] prior,int count){for(int a=0;a<count;a++){double dot=0;for(int j=0;j<axis.length;j++)dot+=axis[j]*prior[a][j];for(int j=0;j<axis.length;j++)axis[j]-=dot*prior[a][j];}}
    private static double normalize(double[] axis){double norm=0;for(double v:axis)norm+=v*v;norm=Math.sqrt(norm);if(norm>1e-12)for(int j=0;j<axis.length;j++)axis[j]/=norm;return norm;}
    private void cluster(){
        List<Node> known=new ArrayList<>();for(Node n:nodes)if(n.indexed)known.add(n);if(known.isEmpty())return;
        int k=Math.min(5,Math.max(1,(int)Math.sqrt(known.size()/2d)));float[][] centers=new float[k][3];
        centers[0]=new float[]{known.get(0).x,known.get(0).y,known.get(0).z};
        for(int c=1;c<k;c++){Node far=known.get(0);float best=-1;for(Node n:known){float distance=Float.MAX_VALUE;for(int j=0;j<c;j++)distance=Math.min(distance,dist(n,centers[j]));if(distance>best){best=distance;far=n;}}centers[c]=new float[]{far.x,far.y,far.z};}
        for(int pass=0;pass<10;pass++){float[][] sums=new float[k][3];int[] counts=new int[k];for(Node n:known){int best=0;for(int c=1;c<k;c++)if(dist(n,centers[c])<dist(n,centers[best]))best=c;n.cluster=best;counts[best]++;sums[best][0]+=n.x;sums[best][1]+=n.y;sums[best][2]+=n.z;}for(int c=0;c<k;c++)if(counts[c]>0)for(int j=0;j<3;j++)centers[c][j]=sums[c][j]/counts[c];}
        for(int c=0;c<k;c++){Map<String,Integer> topics=new TreeMap<>();for(Node n:known)if(n.cluster==c&&!n.topic.isEmpty())topics.put(n.topic,topics.getOrDefault(n.topic,0)+1);String label="主题 "+(c+1);int best=0;for(Map.Entry<String,Integer> e:topics.entrySet())if(e.getValue()>best){label=e.getKey();best=e.getValue();}clusters.add(label);}
    }
    private static float dist(Node n,float[] p){return (n.x-p[0])*(n.x-p[0])+(n.y-p[1])*(n.y-p[1])+(n.z-p[2])*(n.z-p[2]);}
    private static Set<String> names(JSONObject item){Set<String> names=new HashSet<>();JSONArray entities=item.optJSONArray("entities");if(entities!=null)for(int i=0;i<entities.length();i++){JSONObject e=entities.optJSONObject(i);if(e==null)continue;names.add(norm(e.optString("name")));JSONArray aliases=e.optJSONArray("aliases");if(aliases!=null)for(int j=0;j<aliases.length();j++)names.add(norm(aliases.optString(j)));}names.remove("");return names;}
    private static String norm(String s){return java.text.Normalizer.normalize(s,java.text.Normalizer.Form.NFKC).toLowerCase(Locale.ROOT).replaceAll("[\\p{P}\\p{S}\\s]+","");}
    private void connect(){
        Set<String> seen=new HashSet<>();for(int i=0;i<nodes.size();i++){JSONArray relations=nodes.get(i).memory.optJSONArray("relations");if(relations==null)continue;Set<String> proof=names(nodes.get(i).memory);
            for(int r=0;r<relations.length();r++){JSONObject edge=relations.optJSONObject(r);if(edge==null)continue;String from=norm(edge.optString("from")),to=norm(edge.optString("to")),p=edge.optString("predicate");if(!proof.contains(from)||!proof.contains(to)||p.isEmpty())continue;
                for(int j=0;j<nodes.size();j++)if(i!=j&&(nodes.get(i).memory.optString("conversation").equals(nodes.get(j).memory.optString("conversation")))){Set<String> target=names(nodes.get(j).memory);if(target.contains(from)||target.contains(to)){String key=Math.min(i,j)+":"+Math.max(i,j)+":"+p;if(seen.add(key))edges.add(new Edge(i,j,p,nodes.get(i).id));}}
            }
        }
    }
    int degree(int index){int n=0;for(Edge e:edges)if(e.from==index||e.to==index)n++;return n;}
}
