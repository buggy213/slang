// builtin-volatile-raytracing.slang

// Test that subgroup builtins used in ray tracing shaders get OpDecorate Volatile.

//TEST:SIMPLE(filecheck=CHECK): -target spirv-asm -entry main -stage raygeneration -emit-spirv-directly

// CHECK-DAG: OpDecorate %[[LANEID:[A-Za-z0-9_]+]] BuiltIn SubgroupLocalInvocationId
// CHECK-DAG: OpDecorate %[[LANEID]] Volatile

RaytracingAccelerationStructure accel;
RWStructuredBuffer<uint> output;

[shader("raygeneration")]
void main()
{
    uint laneIdx = WaveGetLaneIndex();
    output[0] = laneIdx;
}
