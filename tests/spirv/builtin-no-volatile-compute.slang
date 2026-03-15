// builtin-no-volatile-compute.slang

// Test that subgroup builtins in compute shaders do NOT get OpDecorate Volatile.

//TEST:SIMPLE(filecheck=CHECK): -target spirv-asm -entry main -stage compute -emit-spirv-directly

// CHECK-DAG: OpDecorate %[[LANEID:[A-Za-z0-9_]+]] BuiltIn SubgroupLocalInvocationId
// CHECK-NOT: OpDecorate %[[LANEID]] Volatile

RWStructuredBuffer<uint> output;

[numthreads(64, 1, 1)]
[shader("compute")]
void main()
{
    uint laneIdx = WaveGetLaneIndex();
    output[0] = laneIdx;
}
