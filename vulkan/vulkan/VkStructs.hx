package vulkan;

import cpp.UInt64;
import cpp.Char;
import cpp.ConstPointer;
import cpp.Callable;
import cpp.RawPointer;
import cpp.RawConstPointer;
import cpp.ConstPointer;
import cpp.SizeT;
import cpp.UInt32;
import cpp.Float32;
import cpp.UInt8;
import vulkan.VkEnums;
import vulkan.VkTypes;
import vulkan.VkFlagbits;
import vulkan.VkOp;

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkExtent2D")
extern class VkExtent2D {
	@:haxe.warning("-WAll")
	public function new() {}
	var width:UInt32;
	var height:UInt32;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkExtent3D")
extern class VkExtent3D {
	@:haxe.warning("-WAll")
	public function new() {}
	var width:UInt32;
	var height:UInt32;
	var depth:UInt32;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkOffset2D")
extern class VkOffset2D {
	@:haxe.warning("-WAll")
	public function new() {}
	var x:Int;
	var y:Int;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkOffset3D")
extern class VkOffset3D {
	@:haxe.warning("-WAll")
	public function new() {}
	var x:Int;
	var y:Int;
	var z:Int;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkRect2D")
extern class VkRect2D {
	@:haxe.warning("-WAll")
	public function new() {}
	var offset:VkOffset2D;
	var extent:VkExtent2D;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkBaseInStructure")
extern class VkBaseInStructure {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<VkBaseInStructure>;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkBaseOutStructure")
extern class VkBaseOutStructure {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawPointer<VkBaseOutStructure>;
}

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkAllocationFunction")
typedef PFN_vkAllocationFunction = Callable<(pUserData:RawPointer<cpp.Void>, size:SizeT, alignment:SizeT,
		allocationScope:VkSystemAllocationScope) -> RawPointer<cpp.Void>>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkFreeFunction")
typedef PFN_vkFreeFunction = Callable<(pUserData:RawPointer<cpp.Void>, pMemory:RawPointer<cpp.Void>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkInternalAllocationNotification")
typedef PFN_vkInternalAllocationNotification = Callable<(pUserData:RawPointer<cpp.Void>, size:SizeT, allocationType:VkInternalAllocationType,
		allocationScope:VkSystemAllocationScope) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkInternalFreeNotification")
typedef PFN_vkInternalFreeNotification = Callable<(pUserData:RawPointer<cpp.Void>, size:SizeT, allocationType:VkInternalAllocationType,
		allocationScope:VkSystemAllocationScope) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkReallocationFunction")
typedef PFN_vkReallocationFunction = Callable<(pUserData:RawPointer<cpp.Void>, pOriginal:RawPointer<cpp.Void>, size:SizeT, alignment:SizeT,
		allocationScope:VkSystemAllocationScope) -> RawPointer<cpp.Void>>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkVoidFunction")
typedef PFN_vkVoidFunction = Callable<(Void) -> Void>;

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkAllocationCallbacks")
extern class VkAllocationCallbacks {
	@:haxe.warning("-WAll")
	public function new() {}
	var pUserData:RawPointer<cpp.Void>;
	var pfnAllocation:PFN_vkAllocationFunction;
	var pfnReallocation:PFN_vkReallocationFunction;
	var pfnFree:PFN_vkFreeFunction;
	var pfnInternalAllocation:PFN_vkInternalAllocationNotification;
	var pfnInternalFree:PFN_vkInternalFreeNotification;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkApplicationInfo")
extern class VkApplicationInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var pApplicationName:ConstPointer<cpp.Char>;
	var applicationVersion:UInt32;
	var pEngineName:ConstPointer<cpp.Char>;
	var engineVersion:UInt32;
	var apiVersion:UInt32;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkFormatProperties")
extern class VkFormatProperties {
	@:haxe.warning("-WAll")
	public function new() {}
	var linearTilingFeatures:VkFormatFeatureFlags;
	var optimalTilingFeatures:VkFormatFeatureFlags;
	var bufferFeatures:VkFormatFeatureFlags;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkImageFormatProperties")
extern class VkImageFormatProperties {
	@:haxe.warning("-WAll")
	public function new() {}
	var maxExtent:VkExtent3D;
	var maxMipLevels:UInt32;
	var maxArrayLayers:UInt32;
	var sampleCounts:VkSampleCountFlags;
	var maxResourceSize:VkDeviceSize;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkInstanceCreateInfo")
extern class VkInstanceCreateInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var flags:VkInstanceCreateFlags;
	var pApplicationInfo:RawConstPointer<VkApplicationInfo>;
	var enabledLayerCount:UInt32;
	var ppEnabledLayerNames:RawPointer<RawConstPointer<cpp.Char>>;
	var enabledExtensionCount:UInt32;
	var ppEnabledExtensionNames:RawPointer<RawConstPointer<cpp.Char>>;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkMemoryHeap")
extern class VkMemoryHeap {
	@:haxe.warning("-WAll")
	public function new() {}
	var size:VkDeviceSize;
	var flags:VkMemoryHeapFlags;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkMemoryType")
extern class VkMemoryType {
	@:haxe.warning("-WAll")
	public function new() {}
	var propertyFlags:VkMemoryPropertyFlags;
	var heapIndex:UInt32;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkPhysicalDeviceFeatures")
extern class VkPhysicalDeviceFeatures {
	@:haxe.warning("-WAll")
	public function new() {}
	var robustBufferAccess:VkBool32;
	var fullDrawIndexUint32:VkBool32;
	var imageCubeArray:VkBool32;
	var independentBlend:VkBool32;
	var geometryShader:VkBool32;
	var tessellationShader:VkBool32;
	var sampleRateShading:VkBool32;
	var dualSrcBlend:VkBool32;
	var logicOp:VkBool32;
	var multiDrawIndirect:VkBool32;
	var drawIndirectFirstInstance:VkBool32;
	var depthClamp:VkBool32;
	var depthBiasClamp:VkBool32;
	var fillModeNonSolid:VkBool32;
	var depthBounds:VkBool32;
	var wideLines:VkBool32;
	var largePoints:VkBool32;
	var alphaToOne:VkBool32;
	var multiViewport:VkBool32;
	var samplerAnisotropy:VkBool32;
	var textureCompressionETC2:VkBool32;
	var textureCompressionASTC_LDR:VkBool32;
	var textureCompressionBC:VkBool32;
	var occlusionQueryPrecise:VkBool32;
	var pipelineStatisticsQuery:VkBool32;
	var vertexPipelineStoresAndAtomics:VkBool32;
	var fragmentStoresAndAtomics:VkBool32;
	var shaderTessellationAndGeometryPointSize:VkBool32;
	var shaderImageGatherExtended:VkBool32;
	var shaderStorageImageExtendedFormats:VkBool32;
	var shaderStorageImageMultisample:VkBool32;
	var shaderStorageImageReadWithoutFormat:VkBool32;
	var shaderStorageImageWriteWithoutFormat:VkBool32;
	var shaderUniformBufferArrayDynamicIndexing:VkBool32;
	var shaderSampledImageArrayDynamicIndexing:VkBool32;
	var shaderStorageBufferArrayDynamicIndexing:VkBool32;
	var shaderStorageImageArrayDynamicIndexing:VkBool32;
	var shaderClipDistance:VkBool32;
	var shaderCullDistance:VkBool32;
	var shaderFloat3264:VkBool32;
	var shaderInt64:VkBool32;
	var shaderInt16:VkBool32;
	var shaderResourceResidency:VkBool32;
	var shaderResourceMinLod:VkBool32;
	var sparseBinding:VkBool32;
	var sparseResidencyBuffer:VkBool32;
	var sparseResidencyImage2D:VkBool32;
	var sparseResidencyImage3D:VkBool32;
	var sparseResidency2Samples:VkBool32;
	var sparseResidency4Samples:VkBool32;
	var sparseResidency8Samples:VkBool32;
	var sparseResidency16Samples:VkBool32;
	var sparseResidencyAliased:VkBool32;
	var variableMultisampleRate:VkBool32;
	var inheritedQueries:VkBool32;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkPhysicalDeviceLimits")
extern class VkPhysicalDeviceLimits {
	@:haxe.warning("-WAll")
	public function new() {}
	var maxImageDimension1D:UInt32;
	var maxImageDimension2D:UInt32;
	var maxImageDimension3D:UInt32;
	var maxImageDimensionCube:UInt32;
	var maxImageArrayLayers:UInt32;
	var maxTexelBufferElements:UInt32;
	var maxUniformBufferRange:UInt32;
	var maxStorageBufferRange:UInt32;
	var maxPushConstantsSize:UInt32;
	var maxMemoryAllocationCount:UInt32;
	var maxSamplerAllocationCount:UInt32;
	var bufferImageGranularity:VkDeviceSize;
	var sparseAddressSpaceSize:VkDeviceSize;
	var maxBoundDescriptorSets:UInt32;
	var maxPerStageDescriptorSamplers:UInt32;
	var maxPerStageDescriptorUniformBuffers:UInt32;
	var maxPerStageDescriptorStorageBuffers:UInt32;
	var maxPerStageDescriptorSampledImages:UInt32;
	var maxPerStageDescriptorStorageImages:UInt32;
	var maxPerStageDescriptorInputAttachments:UInt32;
	var maxPerStageResources:UInt32;
	var maxDescriptorSetSamplers:UInt32;
	var maxDescriptorSetUniformBuffers:UInt32;
	var maxDescriptorSetUniformBuffersDynamic:UInt32;
	var maxDescriptorSetStorageBuffers:UInt32;
	var maxDescriptorSetStorageBuffersDynamic:UInt32;
	var maxDescriptorSetSampledImages:UInt32;
	var maxDescriptorSetStorageImages:UInt32;
	var maxDescriptorSetInputAttachments:UInt32;
	var maxVertexInputAttributes:UInt32;
	var maxVertexInputBindings:UInt32;
	var maxVertexInputAttributeOffset:UInt32;
	var maxVertexInputBindingStride:UInt32;
	var maxVertexOutputComponents:UInt32;
	var maxTessellationGenerationLevel:UInt32;
	var maxTessellationPatchSize:UInt32;
	var maxTessellationControlPerVertexInputComponents:UInt32;
	var maxTessellationControlPerVertexOutputComponents:UInt32;
	var maxTessellationControlPerPatchOutputComponents:UInt32;
	var maxTessellationControlTotalOutputComponents:UInt32;
	var maxTessellationEvaluationInputComponents:UInt32;
	var maxTessellationEvaluationOutputComponents:UInt32;
	var maxGeometryShaderInvocations:UInt32;
	var maxGeometryInputComponents:UInt32;
	var maxGeometryOutputComponents:UInt32;
	var maxGeometryOutputVertices:UInt32;
	var maxGeometryTotalOutputComponents:UInt32;
	var maxFragmentInputComponents:UInt32;
	var maxFragmentOutputAttachments:UInt32;
	var maxFragmentDualSrcAttachments:UInt32;
	var maxFragmentCombinedOutputResources:UInt32;
	var maxComputeSharedMemorySize:UInt32;
	// length 3
	var maxComputeWorkGroupCount:RawPointer<UInt32>;
	var maxComputeWorkGroupInvocations:UInt32;
	// length 3
	var maxComputeWorkGroupSize:RawPointer<UInt32>;
	var subPixelPrecisionBits:UInt32;
	var subTexelPrecisionBits:UInt32;
	var mipmapPrecisionBits:UInt32;
	var maxDrawIndexedIndexValue:UInt32;
	var maxDrawIndirectCount:UInt32;
	var maxSamplerLodBias:Float32;
	var maxSamplerAnisotropy:Float32;
	var maxViewports:UInt32;
	// length 2
	var maxViewportDimensions:RawPointer<UInt32>;
	// length 2
	var viewportBoundsRange:RawPointer<Float32>;
	var viewportSubPixelBits:UInt32;
	var minMemoryMapAlignment:SizeT;
	var minTexelBufferOffsetAlignment:VkDeviceSize;
	var minUniformBufferOffsetAlignment:VkDeviceSize;
	var minStorageBufferOffsetAlignment:VkDeviceSize;
	var minTexelOffset:Int;
	var maxTexelOffset:UInt32;
	var minTexelGatherOffset:Int;
	var maxTexelGatherOffset:UInt32;
	var minInterpolationOffset:Float32;
	var maxInterpolationOffset:Float32;
	var subPixelInterpolationOffsetBits:UInt32;
	var maxFramebufferWidth:UInt32;
	var maxFramebufferHeight:UInt32;
	var maxFramebufferLayers:UInt32;
	var framebufferColorSampleCounts:VkSampleCountFlags;
	var framebufferDepthSampleCounts:VkSampleCountFlags;
	var framebufferStencilSampleCounts:VkSampleCountFlags;
	var framebufferNoAttachmentsSampleCounts:VkSampleCountFlags;
	var maxColorAttachments:UInt32;
	var sampledImageColorSampleCounts:VkSampleCountFlags;
	var sampledImageIntegerSampleCounts:VkSampleCountFlags;
	var sampledImageDepthSampleCounts:VkSampleCountFlags;
	var sampledImageStencilSampleCounts:VkSampleCountFlags;
	var storageImageSampleCounts:VkSampleCountFlags;
	var maxSampleMaskWords:UInt32;
	var timestampComputeAndGraphics:VkBool32;
	var timestampPeriod:Float32;
	var maxClipDistances:UInt32;
	var maxCullDistances:UInt32;
	var maxCombinedClipAndCullDistances:UInt32;
	var discreteQueuePriorities:UInt32;
	// length 2
	var pointSizeRange:RawPointer<Float32>;
	// length 2
	var lineWidthRange:RawPointer<Float32>;
	var pointSizeGranularity:Float32;
	var lineWidthGranularity:Float32;
	var strictLines:VkBool32;
	var standardSampleLocations:VkBool32;
	var optimalBufferCopyOffsetAlignment:VkDeviceSize;
	var optimalBufferCopyRowPitchAlignment:VkDeviceSize;
	var nonCoherentAtomSize:VkDeviceSize;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkPhysicalDeviceMemoryProperties")
extern class VkPhysicalDeviceMemoryProperties {
	@:haxe.warning("-WAll")
	public function new() {}
	var memoryTypeCount:UInt32;
	// length 32
	var memoryTypes:RawPointer<VkMemoryType>;
	var memoryHeapCount:UInt32;
	// length 16
	var memoryHeaps:RawPointer<VkMemoryHeap>;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkPhysicalDeviceSparseProperties")
extern class VkPhysicalDeviceSparseProperties {
	@:haxe.warning("-WAll")
	public function new() {}
	var residencyStandard2DBlockShape:VkBool32;
	var residencyStandard2DMultisampleBlockShape:VkBool32;
	var residencyStandard3DBlockShape:VkBool32;
	var residencyAlignedMipSize:VkBool32;
	var residencyNonResidentStrict:VkBool32;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkPhysicalDeviceProperties")
extern class VkPhysicalDeviceProperties {
	@:haxe.warning("-WAll")
	public function new() {}
	var apiVersion:UInt32;
	var driverVersion:UInt32;
	var vendorID:UInt32;
	var deviceID:UInt32;
	var deviceType:VkPhysicalDeviceType;
	// length 256
	var deviceName:RawPointer<cpp.Char>;
	// length 16
	var pipelineCacheUUID:RawPointer<UInt8>;
	var limits:VkPhysicalDeviceLimits;
	var sparseProperties:VkPhysicalDeviceSparseProperties;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkQueueFamilyProperties")
extern class VkQueueFamilyProperties {
	@:haxe.warning("-WAll")
	public function new() {}
	var queueFlags:VkQueueFlags;
	var queueCount:UInt32;
	var timestampValidBits:UInt32;
	var minImageTransferGranularity:VkExtent3D;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkDeviceQueueCreateInfo")
extern class VkDeviceQueueCreateInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var flags:VkDeviceQueueCreateFlags;
	var queueFamilyIndex:UInt32;
	var queueCount:UInt32;
	var pQueuePriorities:RawConstPointer<Float32>;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkDeviceCreateInfo")
extern class VkDeviceCreateInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;

	var flags:VkDeviceCreateFlags;

	var queueCreateInfoCount:UInt32;
	var pQueueCreateInfos:RawConstPointer<VkDeviceQueueCreateInfo>;

	/**
	 * enabledLayerCount is legacy and not used
	 */
	var enabledLayerCount:UInt32;

	/**
	 * ppEnabledLayerNames is legacy and not used
	**/
	var ppEnabledLayerNames:RawPointer<ConstPointer<cpp.Char>>;

	var enabledExtensionCount:UInt32;
	var ppEnabledExtensionNames:RawPointer<ConstPointer<cpp.Char>>;
	var pEnabledFeatures:RawConstPointer<VkPhysicalDeviceFeatures>;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkExtensionProperties")
extern class VkExtensionProperties {
	@:haxe.warning("-WAll")
	public function new() {}
	// length 256
	var extensionName:RawPointer<cpp.Char>;
	var specVersion:UInt32;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkLayerProperties")
extern class VkLayerProperties {
	@:haxe.warning("-WAll")
	public function new() {}
	// length 256
	var layerName:RawPointer<cpp.Char>;
	var specVersion:UInt32;
	var implementationVersion:UInt32;
	// length 256
	var description:RawPointer<cpp.Char>;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkSubmitInfo")
extern class VkSubmitInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var waitSemaphoreCount:UInt32;
	var pWaitSemaphores:RawConstPointer<VkSemaphore>;
	var pWaitDstStageMask:RawConstPointer<VkPipelineStageFlags>;
	var commandBufferCount:UInt32;
	var pCommandBuffers:RawConstPointer<VkCommandBuffer>;
	var signalSemaphoreCount:UInt32;
	var pSignalSemaphores:RawConstPointer<VkSemaphore>;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkMappedMemoryRange")
extern class VkMappedMemoryRange {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var memory:VkDeviceMemory;
	var offset:VkDeviceSize;
	var size:VkDeviceSize;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkMemoryAllocateInfo")
extern class VkMemoryAllocateInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var allocationSize:VkDeviceSize;
	var memoryTypeIndex:UInt32;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkMemoryRequirements")
extern class VkMemoryRequirements {
	@:haxe.warning("-WAll")
	public function new() {}
	var size:VkDeviceSize;
	var alignment:VkDeviceSize;
	var memoryTypeBits:UInt32;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkImageSubresource")
extern class VkImageSubresource {
	@:haxe.warning("-WAll")
	public function new() {}
	var aspectMask:VkImageAspectFlags;
	var mipLevel:UInt32;
	var arrayLayer:UInt32;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkSparseImageFormatProperties")
extern class VkSparseImageFormatProperties {
	@:haxe.warning("-WAll")
	public function new() {}
	var aspectMask:VkImageAspectFlags;
	var imageGranularity:VkExtent3D;
	var flags:VkSparseImageFormatFlags;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkSparseImageMemoryBind")
extern class VkSparseImageMemoryBind {
	@:haxe.warning("-WAll")
	public function new() {}
	var subresource:VkImageSubresource;
	var offset:VkOffset3D;
	var extent:VkExtent3D;
	var memory:VkDeviceMemory;
	var memoryOffset:VkDeviceSize;
	var flags:VkSparseMemoryBindFlags;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkSparseImageMemoryBindInfo")
extern class VkSparseImageMemoryBindInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var image:VkImage;
	var bindCount:UInt32;
	var pBinds:RawConstPointer<VkSparseImageMemoryBind>;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkSparseImageMemoryRequirements")
extern class VkSparseImageMemoryRequirements {
	@:haxe.warning("-WAll")
	public function new() {}
	var formatProperties:VkSparseImageFormatProperties;
	var imageMipTailFirstLod:UInt32;
	var imageMipTailSize:VkDeviceSize;
	var imageMipTailOffset:VkDeviceSize;
	var imageMipTailStride:VkDeviceSize;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkSparseMemoryBind")
extern class VkSparseMemoryBind {
	@:haxe.warning("-WAll")
	public function new() {}
	var resourceOffset:VkDeviceSize;
	var size:VkDeviceSize;
	var memory:VkDeviceMemory;
	var memoryOffset:VkDeviceSize;
	var flags:VkSparseMemoryBindFlags;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkSparseBufferMemoryBindInfo")
extern class VkSparseBufferMemoryBindInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var buffer:VkBuffer;
	var bindCount:UInt32;
	var pBinds:RawConstPointer<VkSparseMemoryBind>;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkSparseImageOpaqueMemoryBindInfo")
extern class VkSparseImageOpaqueMemoryBindInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var image:VkImage;
	var bindCount:UInt32;
	var pBinds:RawConstPointer<VkSparseMemoryBind>;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkBindSparseInfo")
extern class VkBindSparseInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var waitSemaphoreCount:UInt32;
	var pWaitSemaphores:RawConstPointer<VkSemaphore>;
	var bufferBindCount:UInt32;
	var pBufferBinds:RawConstPointer<VkSparseBufferMemoryBindInfo>;
	var imageOpaqueBindCount:UInt32;
	var pImageOpaqueBinds:RawConstPointer<VkSparseImageOpaqueMemoryBindInfo>;
	var imageBindCount:UInt32;
	var pImageBinds:RawConstPointer<VkSparseImageMemoryBindInfo>;
	var signalSemaphoreCount:UInt32;
	var pSignalSemaphores:RawConstPointer<VkSemaphore>;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkFenceCreateInfo")
extern class VkFenceCreateInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var flags:VkFenceCreateFlags;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkSemaphoreCreateInfo")
extern class VkSemaphoreCreateInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var flags:VkSemaphoreCreateFlags;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkQueryPoolCreateInfo")
extern class VkQueryPoolCreateInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var flags:VkQueryPoolCreateFlags;
	var queryType:VkQueryType;
	var queryCount:UInt32;
	var pipelineStatistics:VkQueryPipelineStatisticFlags;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkBufferCreateInfo")
extern class VkBufferCreateInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var flags:VkBufferCreateFlags;
	var size:VkDeviceSize;
	var usage:VkBufferUsageFlags;
	var sharingMode:VkSharingMode;
	var queueFamilyIndexCount:UInt32;
	var pQueueFamilyIndices:RawConstPointer<UInt32>;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkImageCreateInfo")
extern class VkImageCreateInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var flags:VkImageCreateFlags;
	var imageType:VkImageType;
	var format:VkFormat;
	var extent:VkExtent3D;
	var mipLevels:UInt32;
	var arrayLayers:UInt32;
	var samples:VkSampleCountFlagBits;
	var tiling:VkImageTiling;
	var usage:VkImageUsageFlags;
	var sharingMode:VkSharingMode;
	var queueFamilyIndexCount:UInt32;
	var pQueueFamilyIndices:RawConstPointer<UInt32>;
	var initialLayout:VkImageLayout;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkSubresourceLayout")
extern class VkSubresourceLayout {
	@:haxe.warning("-WAll")
	public function new() {}
	var offset:VkDeviceSize;
	var size:VkDeviceSize;
	var rowPitch:VkDeviceSize;
	var arrayPitch:VkDeviceSize;
	var depthPitch:VkDeviceSize;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkComponentMapping")
extern class VkComponentMapping {
	@:haxe.warning("-WAll")
	public function new() {}
	var r:VkComponentSwizzle;
	var g:VkComponentSwizzle;
	var b:VkComponentSwizzle;
	var a:VkComponentSwizzle;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkImageSubresourceRange")
extern class VkImageSubresourceRange {
	@:haxe.warning("-WAll")
	public function new() {}
	var aspectMask:VkImageAspectFlags;
	var baseMipLevel:UInt32;
	var levelCount:UInt32;
	var baseArrayLayer:UInt32;
	var layerCount:UInt32;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkImageViewCreateInfo")
extern class VkImageViewCreateInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var flags:VkImageViewCreateFlags;
	var image:VkImage;
	var viewType:VkImageViewType;
	var format:VkFormat;
	var components:VkComponentMapping;
	var subresourceRange:VkImageSubresourceRange;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkCommandPoolCreateInfo")
extern class VkCommandPoolCreateInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var flags:VkCommandPoolCreateFlags;
	var queueFamilyIndex:UInt32;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkCommandBufferAllocateInfo")
extern class VkCommandBufferAllocateInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var commandPool:VkCommandPool;
	var level:VkCommandBufferLevel;
	var commandBufferCount:UInt32;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkCommandBufferInheritanceInfo")
extern class VkCommandBufferInheritanceInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var renderPass:VkRenderPass;
	var subpass:UInt32;
	var framebuffer:VkFramebuffer;
	var occlusionQueryEnable:VkBool32;
	var queryFlags:VkQueryControlFlags;
	var pipelineStatistics:VkQueryPipelineStatisticFlags;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkCommandBufferBeginInfo")
extern class VkCommandBufferBeginInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var flags:VkCommandBufferUsageFlags;
	var pInheritanceInfo:RawConstPointer<VkCommandBufferInheritanceInfo>;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkBufferCopy")
extern class VkBufferCopy {
	@:haxe.warning("-WAll")
	public function new() {}
	var srcOffset:VkDeviceSize;
	var dstOffset:VkDeviceSize;
	var size:VkDeviceSize;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkImageSubresourceLayers")
extern class VkImageSubresourceLayers {
	@:haxe.warning("-WAll")
	public function new() {}
	var aspectMask:VkImageAspectFlags;
	var mipLevel:UInt32;
	var baseArrayLayer:UInt32;
	var layerCount:UInt32;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkBufferImageCopy")
extern class VkBufferImageCopy {
	@:haxe.warning("-WAll")
	public function new() {}
	var bufferOffset:VkDeviceSize;
	var bufferRowLength:UInt32;
	var bufferImageHeight:UInt32;
	var imageSubresource:VkImageSubresourceLayers;
	var imageOffset:VkOffset3D;
	var imageExtent:VkExtent3D;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkImageCopy")
extern class VkImageCopy {
	@:haxe.warning("-WAll")
	public function new() {}
	var srcSubresource:VkImageSubresourceLayers;
	var srcOffset:VkOffset3D;
	var dstSubresource:VkImageSubresourceLayers;
	var dstOffset:VkOffset3D;
	var extent:VkExtent3D;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkBufferMemoryBarrier")
extern class VkBufferMemoryBarrier {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var srcAccessMask:VkAccessFlags;
	var dstAccessMask:VkAccessFlags;
	var srcQueueFamilyIndex:UInt32;
	var dstQueueFamilyIndex:UInt32;
	var buffer:VkBuffer;
	var offset:VkDeviceSize;
	var size:VkDeviceSize;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkImageMemoryBarrier")
extern class VkImageMemoryBarrier {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var srcAccessMask:VkAccessFlags;
	var dstAccessMask:VkAccessFlags;
	var oldLayout:VkImageLayout;
	var newLayout:VkImageLayout;
	var srcQueueFamilyIndex:UInt32;
	var dstQueueFamilyIndex:UInt32;
	var image:VkImage;
	var subresourceRange:VkImageSubresourceRange;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkMemoryBarrier")
extern class VkMemoryBarrier {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var srcAccessMask:VkAccessFlags;
	var dstAccessMask:VkAccessFlags;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkDispatchIndirectCommand")
extern class VkDispatchIndirectCommand {
	@:haxe.warning("-WAll")
	public function new() {}
	var x:UInt32;
	var y:UInt32;
	var z:UInt32;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkPipelineCacheHeaderVersionOne")
extern class VkPipelineCacheHeaderVersionOne {
	@:haxe.warning("-WAll")
	public function new() {}
	var headerSize:UInt32;
	var headerVersion:VkPipelineCacheHeaderVersion;
	var vendorID:UInt32;
	var deviceID:UInt32;
	// length 16
	var pipelineCacheUUID:RawPointer<UInt8>;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkEventCreateInfo")
extern class VkEventCreateInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var flags:VkEventCreateFlags;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkBufferViewCreateInfo")
extern class VkBufferViewCreateInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var flags:VkBufferViewCreateFlags;
	var buffer:VkBuffer;
	var format:VkFormat;
	var offset:VkDeviceSize;
	var range:VkDeviceSize;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkShaderModuleCreateInfo")
extern class VkShaderModuleCreateInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var flags:VkShaderModuleCreateFlags;
	var codeSize:SizeT;
	var pCode:RawConstPointer<UInt32>;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkPipelineCacheCreateInfo")
extern class VkPipelineCacheCreateInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var flags:VkPipelineCacheCreateFlags;
	var initialDataSize:SizeT;
	var pInitialData:RawConstPointer<cpp.Void>;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkSpecializationMapEntry")
extern class VkSpecializationMapEntry {
	@:haxe.warning("-WAll")
	public function new() {}
	var constantID:UInt32;
	var offset:UInt32;
	var size:SizeT;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkSpecializationInfo")
extern class VkSpecializationInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var mapEntryCount:UInt32;
	var pMapEntries:RawConstPointer<VkSpecializationMapEntry>;
	var dataSize_Siz:SizeT;
	var pData:RawConstPointer<cpp.Void>;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkPipelineShaderStageCreateInfo")
extern class VkPipelineShaderStageCreateInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var flags:VkPipelineShaderStageCreateFlags;
	var stage:VkShaderStageFlagBits;
	var module:VkShaderModule;
	var pName:ConstPointer<cpp.Char>;
	var pSpecializationInfo:RawConstPointer<VkSpecializationInfo>;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkComputePipelineCreateInfo")
extern class VkComputePipelineCreateInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var flags:VkPipelineCreateFlags;
	var stage:VkPipelineShaderStageCreateInfo;
	var layout:VkPipelineLayout;
	var basePipelineHandle:VkPipeline;
	var basePipelineIndex:Int;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkPushConstantRange")
extern class VkPushConstantRange {
	@:haxe.warning("-WAll")
	public function new() {}
	var stageFlags:VkShaderStageFlags;
	var offset:UInt32;
	var size:UInt32;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkPipelineLayoutCreateInfo")
extern class VkPipelineLayoutCreateInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var flags:VkPipelineLayoutCreateFlags;
	var setLayoutCount:UInt32;
	var pSetLayouts:RawConstPointer<VkDescriptorSetLayout>;
	var pushConstantRangeCount:UInt32;
	var pPushConstantRanges:RawConstPointer<VkPushConstantRange>;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkSamplerCreateInfo")
extern class VkSamplerCreateInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var flags:VkSamplerCreateFlags;
	var magFilter:VkFilter;
	var minFilter:VkFilter;
	var mipmapMode:VkSamplerMipmapMode;
	var addressModeU:VkSamplerAddressMode;
	var addressModeV:VkSamplerAddressMode;
	var addressModeW:VkSamplerAddressMode;
	var mipLodBias:Float32;
	var anisotropyEnable:VkBool32;
	var maxAnisotropy:Float32;
	var compareEnable:VkBool32;
	var compareOp:VkCompareOp;
	var minLod:Float32;
	var maxLod:Float32;
	var borderColor:VkBorderColor;
	var unnormalizedCoordinates:VkBool32;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkCopyDescriptorSet")
extern class VkCopyDescriptorSet {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var srcSet:VkDescriptorSet;
	var srcBinding:UInt32;
	var srcArrayElement:UInt32;
	var dstSet:VkDescriptorSet;
	var dstBinding:UInt32;
	var dstArrayElement:UInt32;
	var descriptorCount:UInt32;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkDescriptorBufferInfo")
extern class VkDescriptorBufferInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var buffer:VkBuffer;
	var offset:VkDeviceSize;
	var range:VkDeviceSize;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkDescriptorImageInfo")
extern class VkDescriptorImageInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sampler:VkSampler;
	var imageView:VkImageView;
	var imageLayout:VkImageLayout;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkDescriptorPoolSize")
extern class VkDescriptorPoolSize {
	@:haxe.warning("-WAll")
	public function new() {}
	var type:VkDescriptorType;
	var descriptorCount:UInt32;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkDescriptorPoolCreateInfo")
extern class VkDescriptorPoolCreateInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var flags:VkDescriptorPoolCreateFlags;
	var maxSets:UInt32;
	var poolSizeCount:UInt32;
	var pPoolSizes:RawConstPointer<VkDescriptorPoolSize>;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkDescriptorSetAllocateInfo")
extern class VkDescriptorSetAllocateInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var descriptorPool:VkDescriptorPool;
	var descriptorSetCount:UInt32;
	var pSetLayouts:RawConstPointer<VkDescriptorSetLayout>;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkDescriptorSetLayoutBinding")
extern class VkDescriptorSetLayoutBinding {
	@:haxe.warning("-WAll")
	public function new() {}
	var binding:UInt32;
	var descriptorType:VkDescriptorType;
	var descriptorCount:UInt32;
	var stageFlags:VkShaderStageFlags;
	var pImmutableSamplers:RawConstPointer<VkSampler>;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkDescriptorSetLayoutCreateInfo")
extern class VkDescriptorSetLayoutCreateInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var flags:VkDescriptorSetLayoutCreateFlags;
	var bindingCount:UInt32;
	var pBindings:RawConstPointer<VkDescriptorSetLayoutBinding>;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkWriteDescriptorSet")
extern class VkWriteDescriptorSet {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var dstSet:VkDescriptorSet;
	var dstBinding:UInt32;
	var dstArrayElement:UInt32;
	var descriptorCount:UInt32;
	var descriptorType:VkDescriptorType;
	var pImageInfo:RawConstPointer<VkDescriptorImageInfo>;
	var pBufferInfo:RawConstPointer<VkDescriptorBufferInfo>;
	var pTexelBufferView:RawConstPointer<VkBufferView>;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkClearColorValue")
extern class VkClearColorValue {
	@:haxe.warning("-WAll")
	public function new() {}
	// length 4
	var Float32:RawPointer<Float32>;
	// length 4
	var int32:RawPointer<Int>;
	// length 4
	var uint32:RawPointer<UInt32>;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkDrawIndexedIndirectCommand")
extern class VkDrawIndexedIndirectCommand {
	@:haxe.warning("-WAll")
	public function new() {}
	var indexCount:UInt32;
	var instanceCount:UInt32;
	var firstIndex:UInt32;
	var vertexOffset:Int;
	var firstInstance:UInt32;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkDrawIndirectCommand")
extern class VkDrawIndirectCommand {
	@:haxe.warning("-WAll")
	public function new() {}
	var vertexCount:UInt32;
	var instanceCount:UInt32;
	var firstVertex:UInt32;
	var firstInstance:UInt32;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkVertexInputAttributeDescription")
extern class VkVertexInputAttributeDescription {
	@:haxe.warning("-WAll")
	public function new() {}
	var location:UInt32;
	var binding:UInt32;
	var format:VkFormat;
	var offset:UInt32;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkVertexInputBindingDescription")
extern class VkVertexInputBindingDescription {
	@:haxe.warning("-WAll")
	public function new() {}
	var binding:UInt32;
	var stride:UInt32;
	var inputRate:VkVertexInputRate;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkViewport")
extern class VkViewport {
	@:haxe.warning("-WAll")
	public function new() {}
	var x:Float32;
	var y:Float32;
	var width:Float32;
	var height:Float32;
	var minDepth:Float32;
	var maxDepth:Float32;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkPipelineColorBlendAttachmentState")
extern class VkPipelineColorBlendAttachmentState {
	@:haxe.warning("-WAll")
	public function new() {}
	var blendEnable:VkBool32;
	var srcColorBlendFactor:VkBlendFactor;
	var dstColorBlendFactor:VkBlendFactor;
	var colorBlendOp:VkBlendOp;
	var srcAlphaBlendFactor:VkBlendFactor;
	var dstAlphaBlendFactor:VkBlendFactor;
	var alphaBlendOp:VkBlendOp;
	var colorWriteMask:VkColorComponentFlags;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkPipelineColorBlendStateCreateInfo")
extern class VkPipelineColorBlendStateCreateInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var flags:VkPipelineColorBlendStateCreateFlags;
	var logicOpEnable:VkBool32;
	var logicOp:VkLogicOp;
	var attachmentCount:UInt32;
	var pAttachments:RawConstPointer<VkPipelineColorBlendAttachmentState>;
	// length 4
	var blendConstants:RawPointer<Float32>;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkPipelineDepthStencilStateCreateInfo")
extern class VkPipelineDepthStencilStateCreateInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var flags:VkPipelineDepthStencilStateCreateFlags;
	var depthTestEnable:VkBool32;
	var depthWriteEnable:VkBool32;
	var depthCompareOp:VkCompareOp;
	var depthBoundsTestEnable:VkBool32;
	var stencilTestEnable:VkBool32;
	var front:VkStencilOpState;
	var back:VkStencilOpState;
	var minDepthBounds:Float32;
	var maxDepthBounds:Float32;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkPipelineDynamicStateCreateInfo")
extern class VkPipelineDynamicStateCreateInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var flags:VkPipelineDynamicStateCreateFlags;
	var dynamicStateCount:UInt32;
	var pDynamicStates:RawConstPointer<VkDynamicState>;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkPipelineInputAssemblyStateCreateInfo")
extern class VkPipelineInputAssemblyStateCreateInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var flags:VkPipelineInputAssemblyStateCreateFlags;
	var topology:VkPrimitiveTopology;
	var primitiveRestartEnable:VkBool32;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkPipelineMultisampleStateCreateInfo")
extern class VkPipelineMultisampleStateCreateInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var flags:VkPipelineMultisampleStateCreateFlags;
	var rasterizationSamples:VkSampleCountFlagBits;
	var sampleShadingEnable:VkBool32;
	var minSampleShading:Float32;
	var pSampleMask:RawConstPointer<VkSampleMask>;
	var alphaToCoverageEnable:VkBool32;
	var alphaToOneEnable:VkBool32;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkPipelineRasterizationStateCreateInfo")
extern class VkPipelineRasterizationStateCreateInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var flags:VkPipelineRasterizationStateCreateFlags;
	var depthClampEnable:VkBool32;
	var rasterizerDiscardEnable:VkBool32;
	var polygonMode:VkPolygonMode;
	var cullMode:VkCullModeFlags;
	var frontFace:VkFrontFace;
	var depthBiasEnable:VkBool32;
	var depthBiasConstantFactor:Float32;
	var depthBiasClamp:Float32;
	var depthBiasSlopeFactor:Float32;
	var lineWidth:Float32;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkPipelineTessellationStateCreateInfo")
extern class VkPipelineTessellationStateCreateInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var flags:VkPipelineTessellationStateCreateFlags;
	var patchControlPoints:UInt32;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkPipelineVertexInputStateCreateInfo")
extern class VkPipelineVertexInputStateCreateInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var flags:VkPipelineVertexInputStateCreateFlags;
	var vertexBindingDescriptionCount:UInt32;
	var pVertexBindingDescriptions:RawConstPointer<VkVertexInputBindingDescription>;
	var vertexAttributeDescriptionCount:UInt32;
	var pVertexAttributeDescriptions:RawConstPointer<VkVertexInputAttributeDescription>;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkPipelineViewportStateCreateInfo")
extern class VkPipelineViewportStateCreateInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var flags:VkPipelineViewportStateCreateFlags;
	var viewportCount:UInt32;
	var pViewports:RawConstPointer<VkViewport>;
	var scissorCount:UInt32;
	var pScissors:RawConstPointer<VkRect2D>;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkGraphicsPipelineCreateInfo")
extern class VkGraphicsPipelineCreateInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var flags:VkPipelineCreateFlags;
	var stageCount:UInt32;
	var pStages:RawConstPointer<VkPipelineShaderStageCreateInfo>;
	var pVertexInputState:RawConstPointer<VkPipelineVertexInputStateCreateInfo>;
	var pInputAssemblyState:RawConstPointer<VkPipelineInputAssemblyStateCreateInfo>;
	var pTessellationState:RawConstPointer<VkPipelineTessellationStateCreateInfo>;
	var pViewportState:RawConstPointer<VkPipelineViewportStateCreateInfo>;
	var pRasterizationState:RawConstPointer<VkPipelineRasterizationStateCreateInfo>;
	var pMultisampleState:RawConstPointer<VkPipelineMultisampleStateCreateInfo>;
	var pDepthStencilState:RawConstPointer<VkPipelineDepthStencilStateCreateInfo>;
	var pColorBlendState:RawConstPointer<VkPipelineColorBlendStateCreateInfo>;
	var pDynamicState:RawConstPointer<VkPipelineDynamicStateCreateInfo>;
	var layout:VkPipelineLayout;
	var renderPass:VkRenderPass;
	var subpass:UInt32;
	var basePipelineHandle:VkPipeline;
	var basePipelineIndex:Int;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkAttachmentDescription")
extern class VkAttachmentDescription {
	@:haxe.warning("-WAll")
	public function new() {}
	var flags:VkAttachmentDescriptionFlags;
	var format:VkFormat;
	var samples:VkSampleCountFlagBits;
	var loadOp:VkAttachmentLoadOp;
	var storeOp:VkAttachmentStoreOp;
	var stencilLoadOp:VkAttachmentLoadOp;
	var stencilStoreOp:VkAttachmentStoreOp;
	var initialLayout:VkImageLayout;
	var finalLayout:VkImageLayout;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkAttachmentReference")
extern class VkAttachmentReference {
	@:haxe.warning("-WAll")
	public function new() {}
	var attachment:UInt32;
	var layout:VkImageLayout;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkFramebufferCreateInfo")
extern class VkFramebufferCreateInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var flags:VkFramebufferCreateFlags;
	var renderPass:VkRenderPass;
	var attachmentCount:UInt32;
	var pAttachments:RawConstPointer<VkImageView>;
	var width:UInt32;
	var height:UInt32;
	var layers:UInt32;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkSubpassDependency")
extern class VkSubpassDependency {
	@:haxe.warning("-WAll")
	public function new() {}
	var srcSubpass:UInt32;
	var dstSubpass:UInt32;
	var srcStageMask:VkPipelineStageFlags;
	var dstStageMask:VkPipelineStageFlags;
	var srcAccessMask:VkAccessFlags;
	var dstAccessMask:VkAccessFlags;
	var dependencyFlags:VkDependencyFlags;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkSubpassDescription")
extern class VkSubpassDescription {
	@:haxe.warning("-WAll")
	public function new() {}
	var flags:VkSubpassDescriptionFlags;
	var pipelineBindPoint:VkPipelineBindPoint;
	var inputAttachmentCount:UInt32;
	var pInputAttachments:RawConstPointer<VkAttachmentReference>;
	var colorAttachmentCount:UInt32;
	var pColorAttachments:VkAttachmentReference;
	var pResolveAttachments:VkAttachmentReference;
	var pDepthStencilAttachment:VkAttachmentReference;
	var preserveAttachmentCount:UInt32;
	var pPreserveAttachments:RawConstPointer<UInt32>;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkRenderPassCreateInfo")
extern class VkRenderPassCreateInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var flags:VkRenderPassCreateFlags;
	var attachmentCount:UInt32;
	var pAttachments:RawConstPointer<VkAttachmentDescription>;
	var subpassCount:UInt32;
	var pSubpasses:RawConstPointer<VkSubpassDescription>;
	var dependencyCount:UInt32;
	var pDependencies:RawConstPointer<VkSubpassDependency>;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkClearDepthStencilValue")
extern class VkClearDepthStencilValue {
	@:haxe.warning("-WAll")
	public function new() {}
	var depth:Float32;
	var stencil:UInt32;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkClearRect")
extern class VkClearRect {
	@:haxe.warning("-WAll")
	public function new() {}
	var rect:VkRect2D;
	var baseArrayLayer:UInt32;
	var layerCount:UInt32;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkClearValue")
extern class VkClearValue {
	@:haxe.warning("-WAll")
	public function new() {}
	var color:VkClearColorValue;
	var depthStencil:VkClearDepthStencilValue;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkClearAttachment")
extern class VkClearAttachment {
	@:haxe.warning("-WAll")
	public function new() {}
	var aspectMask:VkImageAspectFlags;
	var colorAttachment:UInt32;
	var clearValue:VkClearValue;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkImageBlit")
extern class VkImageBlit {
	@:haxe.warning("-WAll")
	public function new() {}
	var srcSubresource:VkImageSubresourceLayers;
	// length 2
	var srcOffsets:RawPointer<VkOffset3D>;
	var dstSubresource:VkImageSubresourceLayers;
	// length 2
	var dstOffsets:RawPointer<VkOffset3D>;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkImageResolve")
extern class VkImageResolve {
	@:haxe.warning("-WAll")
	public function new() {}
	var srcSubresource:VkImageSubresourceLayers;
	var srcOffset:VkOffset3D;
	var dstSubresource:VkImageSubresourceLayers;
	var dstOffset:VkOffset3D;
	var extent:VkExtent3D;
}

@:structAccess
@:include("vulkan/vulkan_core.h")
@:native("VkRenderPassBeginInfo")
extern class VkRenderPassBeginInfo {
	@:haxe.warning("-WAll")
	public function new() {}

	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var renderPass:VkRenderPass;
	var framebuffer:VkFramebuffer;
	var renderArea:VkRect2D;
	var clearValueCount:UInt32;
	var pClearValues:RawConstPointer<VkClearValue>;
}

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCreateInstance")
typedef PFN_vkCreateInstance = Callable<(pCreateInfo:RawConstPointer<VkInstanceCreateInfo>, pAllocator:RawConstPointer<VkAllocationCallbacks>,
		pInstance:RawPointer<VkInstance>) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkDestroyInstance")
typedef PFN_vkDestroyInstance = Callable<(instance:VkInstance, pAllocator:RawConstPointer<VkAllocationCallbacks>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkEnumeratePhysicalDevices")
typedef PFN_vkEnumeratePhysicalDevices = Callable<(instance:VkInstance, pPhysicalDeviceCount:RawPointer<UInt32>,
		pPhysicalDevices:RawPointer<VkPhysicalDevice>) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkGetPhysicalDeviceFeatures")
typedef PFN_vkGetPhysicalDeviceFeatures = Callable<(physicalDevice:VkPhysicalDevice, pFeatures:RawPointer<VkPhysicalDeviceFeatures>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkGetPhysicalDeviceFormatProperties")
typedef PFN_vkGetPhysicalDeviceFormatProperties = Callable<(physicalDevice:VkPhysicalDevice, format:VkFormat,
		pFormatProperties:RawPointer<VkFormatProperties>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkGetPhysicalDeviceImageFormatProperties")
typedef PFN_vkGetPhysicalDeviceImageFormatProperties = Callable<(physicalDevice:VkPhysicalDevice, format:VkFormat, type:VkImageType, tiling:VkImageTiling,
		usage:VkImageUsageFlags, flags:VkImageCreateFlags, pImageFormatProperties:RawPointer<VkImageFormatProperties>) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkGetPhysicalDeviceProperties")
typedef PFN_vkGetPhysicalDeviceProperties = Callable<(physicalDevice:VkPhysicalDevice, pProperties:RawPointer<VkPhysicalDeviceProperties>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkGetPhysicalDeviceQueueFamilyProperties")
typedef PFN_vkGetPhysicalDeviceQueueFamilyProperties = Callable<(physicalDevice:VkPhysicalDevice, pQueueFamilyPropertyCount:RawConstPointer<UInt32>,
		pQueueFamilyProperties:RawPointer<VkQueueFamilyProperties>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkGetPhysicalDeviceMemoryProperties")
typedef PFN_vkGetPhysicalDeviceMemoryProperties = Callable<(physicalDevice:VkPhysicalDevice,
		pMemoryProperties:RawPointer<VkPhysicalDeviceMemoryProperties>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkGetInstanceProcAddr")
typedef PFN_vkGetInstanceProcAddr = Callable<(instance:VkInstance, pName:RawConstPointer<Char>) -> PFN_vkVoidFunction>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkGetDeviceProcAddr")
typedef PFN_vkGetDeviceProcAddr = Callable<(device:VkDevice, pName:RawConstPointer<Char>) -> PFN_vkVoidFunction>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCreateDevice")
typedef PFN_vkCreateDevice = Callable<(physicalDevice:VkPhysicalDevice, pCreateInfo:RawConstPointer<VkDeviceCreateInfo>,
		pAllocator:RawConstPointer<VkAllocationCallbacks>, pDevice:RawPointer<VkDevice>) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkDestroyDevice")
typedef PFN_vkDestroyDevice = Callable<(device:VkDevice, pAllocator:RawConstPointer<VkAllocationCallbacks>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkEnumerateInstanceExtensionProperties")
typedef PFN_vkEnumerateInstanceExtensionProperties = Callable<(pLayerName:RawConstPointer<Char>, pPropertyCount:RawConstPointer<UInt32>,
		pProperties:RawPointer<VkExtensionProperties>) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkEnumerateDeviceExtensionProperties")
typedef PFN_vkEnumerateDeviceExtensionProperties = Callable<(physicalDevice:VkPhysicalDevice, pLayerName:RawConstPointer<Char>,
		pPropertyCount:RawConstPointer<UInt32>, pProperties:RawPointer<VkExtensionProperties>) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkEnumerateInstanceLayerProperties")
typedef PFN_vkEnumerateInstanceLayerProperties = Callable<(pPropertyCount:RawConstPointer<UInt32>, pProperties:RawPointer<VkLayerProperties>) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkEnumerateDeviceLayerProperties")
typedef PFN_vkEnumerateDeviceLayerProperties = Callable<(physicalDevice:VkPhysicalDevice, pPropertyCount:RawConstPointer<UInt32>,
		pProperties:RawPointer<VkLayerProperties>) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkGetDeviceQueue")
typedef PFN_vkGetDeviceQueue = Callable<(device:VkDevice, queueFamilyIndex:UInt32, queueIndex:UInt32, pQueue:RawPointer<VkQueue>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkQueueSubmit")
typedef PFN_vkQueueSubmit = Callable<(queue:VkQueue, submitCount:UInt32, pSubmits:RawConstPointer<VkSubmitInfo>, fence:VkFence) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkQueueWaitIdle")
typedef PFN_vkQueueWaitIdle = Callable<(queue:VkQueue) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkDeviceWaitIdle")
typedef PFN_vkDeviceWaitIdle = Callable<(device:VkDevice) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkAllocateMemory")
typedef PFN_vkAllocateMemory = Callable<(device:VkDevice, pAllocateInfo:RawConstPointer<VkMemoryAllocateInfo>,
		pAllocator:RawConstPointer<VkAllocationCallbacks>, pMemory:RawPointer<VkDeviceMemory>) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkFreeMemory")
typedef PFN_vkFreeMemory = Callable<(device:VkDevice, memory:VkDeviceMemory, pAllocator:RawConstPointer<VkAllocationCallbacks>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkMapMemory")
typedef PFN_vkMapMemory = Callable<(device:VkDevice, memory:VkDeviceMemory, offset:VkDeviceSize, size:VkDeviceSize, flags:VkMemoryMapFlags,
		ppData:RawPointer<RawPointer<cpp.Void>>) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkUnmapMemory")
typedef PFN_vkUnmapMemory = Callable<(device:VkDevice, memory:VkDeviceMemory) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkFlushMappedMemoryRanges")
typedef PFN_vkFlushMappedMemoryRanges = Callable<(device:VkDevice, memoryRangeCount:UInt32, pMemoryRanges:RawConstPointer<VkMappedMemoryRange>) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkInvalidateMappedMemoryRanges")
typedef PFN_vkInvalidateMappedMemoryRanges = Callable<(device:VkDevice, memoryRangeCount:UInt32,
		pMemoryRanges:RawConstPointer<VkMappedMemoryRange>) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkGetDeviceMemoryCommitment")
typedef PFN_vkGetDeviceMemoryCommitment = Callable<(device:VkDevice, memory:VkDeviceMemory, pCommittedMemoryInBytes:RawPointer<VkDeviceSize>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkBindBufferMemory")
typedef PFN_vkBindBufferMemory = Callable<(device:VkDevice, buffer:VkBuffer, memory:VkDeviceMemory, memoryOffset:VkDeviceSize) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkBindImageMemory")
typedef PFN_vkBindImageMemory = Callable<(device:VkDevice, image:VkImage, memory:VkDeviceMemory, memoryOffset:VkDeviceSize) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkGetBufferMemoryRequirements")
typedef PFN_vkGetBufferMemoryRequirements = Callable<(device:VkDevice, buffer:VkBuffer, pMemoryRequirements:RawPointer<VkMemoryRequirements>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkGetImageMemoryRequirements")
typedef PFN_vkGetImageMemoryRequirements = Callable<(device:VkDevice, image:VkImage, pMemoryRequirements:RawPointer<VkMemoryRequirements>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkGetImageSparseMemoryRequirements")
typedef PFN_vkGetImageSparseMemoryRequirements = Callable<(device:VkDevice, image:VkImage, pSparseMemoryRequirementCount:RawConstPointer<UInt32>,
		pSparseMemoryRequirements:RawPointer<VkSparseImageMemoryRequirements>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkGetPhysicalDeviceSparseImageFormatProperties")
typedef PFN_vkGetPhysicalDeviceSparseImageFormatProperties = Callable<(physicalDevice:VkPhysicalDevice, format:VkFormat, type:VkImageType,
		samples:VkSampleCountFlagBits, usage:VkImageUsageFlags, tiling:VkImageTiling, pPropertyCount:RawConstPointer<UInt32>,
		pProperties:RawPointer<VkSparseImageFormatProperties>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkQueueBindSparse")
typedef PFN_vkQueueBindSparse = Callable<(queue:VkQueue, bindInfoCount:UInt32, pBindInfo:RawConstPointer<VkBindSparseInfo>, fence:VkFence) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCreateFence")
typedef PFN_vkCreateFence = Callable<(device:VkDevice, pCreateInfo:RawConstPointer<VkFenceCreateInfo>, pAllocator:RawConstPointer<VkAllocationCallbacks>,
		pFence:RawPointer<VkFence>) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkDestroyFence")
typedef PFN_vkDestroyFence = Callable<(device:VkDevice, fence:VkFence, pAllocator:RawConstPointer<VkAllocationCallbacks>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkResetFences")
typedef PFN_vkResetFences = Callable<(device:VkDevice, fenceCount:UInt32, pFences:RawConstPointer<VkFence>) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkGetFenceStatus")
typedef PFN_vkGetFenceStatus = Callable<(device:VkDevice, fence:VkFence) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkWaitForFences")
typedef PFN_vkWaitForFences = Callable<(device:VkDevice, fenceCount:UInt32, pFences:RawConstPointer<VkFence>, waitAll:VkBool32, timeout:UInt64) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCreateSemaphore")
typedef PFN_vkCreateSemaphore = Callable<(device:VkDevice, pCreateInfo:RawConstPointer<VkSemaphoreCreateInfo>,
		pAllocator:RawConstPointer<VkAllocationCallbacks>, pSemaphore:RawPointer<VkSemaphore>) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkDestroySemaphore")
typedef PFN_vkDestroySemaphore = Callable<(device:VkDevice, semaphore:VkSemaphore, pAllocator:RawConstPointer<VkAllocationCallbacks>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCreateQueryPool")
typedef PFN_vkCreateQueryPool = Callable<(device:VkDevice, pCreateInfo:RawConstPointer<VkQueryPoolCreateInfo>,
		pAllocator:RawConstPointer<VkAllocationCallbacks>, pQueryPool:RawPointer<VkQueryPool>) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkDestroyQueryPool")
typedef PFN_vkDestroyQueryPool = Callable<(device:VkDevice, queryPool:VkQueryPool, pAllocator:RawConstPointer<VkAllocationCallbacks>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkGetQueryPoolResults")
typedef PFN_vkGetQueryPoolResults = Callable<(device:VkDevice, queryPool:VkQueryPool, firstQuery:UInt32, queryCount:UInt32, dataSize:SizeT,
		pData:RawConstPointer<Void>, stride:VkDeviceSize, flags:VkQueryResultFlags) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCreateBuffer")
typedef PFN_vkCreateBuffer = Callable<(device:VkDevice, pCreateInfo:RawConstPointer<VkBufferCreateInfo>, pAllocator:RawConstPointer<VkAllocationCallbacks>,
		pBuffer:RawPointer<VkBuffer>) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkDestroyBuffer")
typedef PFN_vkDestroyBuffer = Callable<(device:VkDevice, buffer:VkBuffer, pAllocator:RawConstPointer<VkAllocationCallbacks>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCreateImage")
typedef PFN_vkCreateImage = Callable<(device:VkDevice, pCreateInfo:RawConstPointer<VkImageCreateInfo>, pAllocator:RawConstPointer<VkAllocationCallbacks>,
		pImage:RawPointer<VkImage>) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkDestroyImage")
typedef PFN_vkDestroyImage = Callable<(device:VkDevice, image:VkImage, pAllocator:RawConstPointer<VkAllocationCallbacks>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkGetImageSubresourceLayout")
typedef PFN_vkGetImageSubresourceLayout = Callable<(device:VkDevice, image:VkImage, pSubresource:RawConstPointer<VkImageSubresource>,
		pLayout:RawPointer<VkSubresourceLayout>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCreateImageView")
typedef PFN_vkCreateImageView = Callable<(device:VkDevice, pCreateInfo:RawConstPointer<VkImageViewCreateInfo>,
		pAllocator:RawConstPointer<VkAllocationCallbacks>, pView:RawPointer<VkImageView>) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkDestroyImageView")
typedef PFN_vkDestroyImageView = Callable<(device:VkDevice, imageView:VkImageView, pAllocator:RawConstPointer<VkAllocationCallbacks>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCreateCommandPool")
typedef PFN_vkCreateCommandPool = Callable<(device:VkDevice, pCreateInfo:RawConstPointer<VkCommandPoolCreateInfo>,
		pAllocator:RawConstPointer<VkAllocationCallbacks>, pCommandPool:RawPointer<VkCommandPool>) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkDestroyCommandPool")
typedef PFN_vkDestroyCommandPool = Callable<(device:VkDevice, commandPool:VkCommandPool, pAllocator:RawConstPointer<VkAllocationCallbacks>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkResetCommandPool")
typedef PFN_vkResetCommandPool = Callable<(device:VkDevice, commandPool:VkCommandPool, flags:VkCommandPoolResetFlags) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkAllocateCommandBuffers")
typedef PFN_vkAllocateCommandBuffers = Callable<(device:VkDevice, pAllocateInfo:RawConstPointer<VkCommandBufferAllocateInfo>,
		pCommandBuffers:RawPointer<VkCommandBuffer>) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkFreeCommandBuffers")
typedef PFN_vkFreeCommandBuffers = Callable<(device:VkDevice, commandPool:VkCommandPool, commandBufferCount:UInt32,
		pCommandBuffers:RawConstPointer<VkCommandBuffer>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkBeginCommandBuffer")
typedef PFN_vkBeginCommandBuffer = Callable<(commandBuffer:VkCommandBuffer, pBeginInfo:RawConstPointer<VkCommandBufferBeginInfo>) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkEndCommandBuffer")
typedef PFN_vkEndCommandBuffer = Callable<(commandBuffer:VkCommandBuffer) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkResetCommandBuffer")
typedef PFN_vkResetCommandBuffer = Callable<(commandBuffer:VkCommandBuffer, flags:VkCommandBufferResetFlags) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCmdCopyBuffer")
typedef PFN_vkCmdCopyBuffer = Callable<(commandBuffer:VkCommandBuffer, srcBuffer:VkBuffer, dstBuffer:VkBuffer, regionCount:UInt32,
		pRegions:RawConstPointer<VkBufferCopy>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCmdCopyImage")
typedef PFN_vkCmdCopyImage = Callable<(commandBuffer:VkCommandBuffer, srcImage:VkImage, srcImageLayout:VkImageLayout, dstImage:VkImage,
		dstImageLayout:VkImageLayout, regionCount:UInt32, pRegions:RawConstPointer<VkImageCopy>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCmdCopyBufferToImage")
typedef PFN_vkCmdCopyBufferToImage = Callable<(commandBuffer:VkCommandBuffer, srcBuffer:VkBuffer, dstImage:VkImage, dstImageLayout:VkImageLayout,
		regionCount:UInt32, pRegions:RawConstPointer<VkBufferImageCopy>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCmdCopyImageToBuffer")
typedef PFN_vkCmdCopyImageToBuffer = Callable<(commandBuffer:VkCommandBuffer, srcImage:VkImage, srcImageLayout:VkImageLayout, dstBuffer:VkBuffer,
		regionCount:UInt32, pRegions:RawConstPointer<VkBufferImageCopy>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCmdUpdateBuffer")
typedef PFN_vkCmdUpdateBuffer = Callable<(commandBuffer:VkCommandBuffer, dstBuffer:VkBuffer, dstOffset:VkDeviceSize, dataSize:VkDeviceSize,
		pData:RawConstPointer<Void>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCmdFillBuffer")
typedef PFN_vkCmdFillBuffer = Callable<(commandBuffer:VkCommandBuffer, dstBuffer:VkBuffer, dstOffset:VkDeviceSize, size:VkDeviceSize, data:UInt32) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCmdPipelineBarrier")
typedef PFN_vkCmdPipelineBarrier = Callable<(commandBuffer:VkCommandBuffer, srcStageMask:VkPipelineStageFlags, dstStageMask:VkPipelineStageFlags,
		dependencyFlags:VkDependencyFlags, memoryBarrierCount:UInt32, pMemoryBarriers:RawConstPointer<VkMemoryBarrier>, bufferMemoryBarrierCount:UInt32,
		pBufferMemoryBarriers:RawConstPointer<VkBufferMemoryBarrier>, imageMemoryBarrierCount:UInt32,
		pImageMemoryBarriers:RawConstPointer<VkImageMemoryBarrier>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCmdBeginQuery")
typedef PFN_vkCmdBeginQuery = Callable<(commandBuffer:VkCommandBuffer, queryPool:VkQueryPool, query:UInt32, flags:VkQueryControlFlags) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCmdEndQuery")
typedef PFN_vkCmdEndQuery = Callable<(commandBuffer:VkCommandBuffer, queryPool:VkQueryPool, query:UInt32) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCmdResetQueryPool")
typedef PFN_vkCmdResetQueryPool = Callable<(commandBuffer:VkCommandBuffer, queryPool:VkQueryPool, firstQuery:UInt32, queryCount:UInt32) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCmdWriteTimestamp")
typedef PFN_vkCmdWriteTimestamp = Callable<(commandBuffer:VkCommandBuffer, pipelineStage:VkPipelineStageFlagBits, queryPool:VkQueryPool, query:UInt32) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCmdCopyQueryPoolResults")
typedef PFN_vkCmdCopyQueryPoolResults = Callable<(commandBuffer:VkCommandBuffer, queryPool:VkQueryPool, firstQuery:UInt32, queryCount:UInt32,
		dstBuffer:VkBuffer, dstOffset:VkDeviceSize, stride:VkDeviceSize, flags:VkQueryResultFlags) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCmdExecuteCommands")
typedef PFN_vkCmdExecuteCommands = Callable<(commandBuffer:VkCommandBuffer, commandBufferCount:UInt32,
		pCommandBuffers:RawConstPointer<VkCommandBuffer>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCreateEvent")
typedef PFN_vkCreateEvent = Callable<(device:VkDevice, pCreateInfo:RawConstPointer<VkEventCreateInfo>, pAllocator:RawConstPointer<VkAllocationCallbacks>,
		pEvent:RawPointer<VkEvent>) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkDestroyEvent")
typedef PFN_vkDestroyEvent = Callable<(device:VkDevice, event:VkEvent, pAllocator:RawConstPointer<VkAllocationCallbacks>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkGetEventStatus")
typedef PFN_vkGetEventStatus = Callable<(device:VkDevice, event:VkEvent) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkSetEvent")
typedef PFN_vkSetEvent = Callable<(device:VkDevice, event:VkEvent) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkResetEvent")
typedef PFN_vkResetEvent = Callable<(device:VkDevice, event:VkEvent) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCreateBufferView")
typedef PFN_vkCreateBufferView = Callable<(device:VkDevice, pCreateInfo:RawConstPointer<VkBufferViewCreateInfo>,
		pAllocator:RawConstPointer<VkAllocationCallbacks>, pView:RawPointer<VkBufferView>) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkDestroyBufferView")
typedef PFN_vkDestroyBufferView = Callable<(device:VkDevice, bufferView:VkBufferView, pAllocator:RawConstPointer<VkAllocationCallbacks>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCreateShaderModule")
typedef PFN_vkCreateShaderModule = Callable<(device:VkDevice, pCreateInfo:RawConstPointer<VkShaderModuleCreateInfo>,
		pAllocator:RawConstPointer<VkAllocationCallbacks>, pShaderModule:RawPointer<VkShaderModule>) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkDestroyShaderModule")
typedef PFN_vkDestroyShaderModule = Callable<(device:VkDevice, shaderModule:VkShaderModule, pAllocator:RawConstPointer<VkAllocationCallbacks>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCreatePipelineCache")
typedef PFN_vkCreatePipelineCache = Callable<(device:VkDevice, pCreateInfo:RawConstPointer<VkPipelineCacheCreateInfo>,
		pAllocator:RawConstPointer<VkAllocationCallbacks>, pPipelineCache:RawPointer<VkPipelineCache>) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkDestroyPipelineCache")
typedef PFN_vkDestroyPipelineCache = Callable<(device:VkDevice, pipelineCache:VkPipelineCache, pAllocator:RawConstPointer<VkAllocationCallbacks>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkGetPipelineCacheData")
typedef PFN_vkGetPipelineCacheData = Callable<(device:VkDevice, pipelineCache:VkPipelineCache, pDataSize:RawConstPointer<SizeT>,
		pData:RawPointer<Void>) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkMergePipelineCaches")
typedef PFN_vkMergePipelineCaches = Callable<(device:VkDevice, dstCache:VkPipelineCache, srcCacheCount:UInt32,
		pSrcCaches:RawConstPointer<VkPipelineCache>) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCreateComputePipelines")
typedef PFN_vkCreateComputePipelines = Callable<(device:VkDevice, pipelineCache:VkPipelineCache, createInfoCount:UInt32,
		pCreateInfos:RawConstPointer<VkComputePipelineCreateInfo>, pAllocator:RawConstPointer<VkAllocationCallbacks>,
		pPipelines:RawPointer<VkPipeline>) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkDestroyPipeline")
typedef PFN_vkDestroyPipeline = Callable<(device:VkDevice, pipeline:VkPipeline, pAllocator:RawConstPointer<VkAllocationCallbacks>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCreatePipelineLayout")
typedef PFN_vkCreatePipelineLayout = Callable<(device:VkDevice, pCreateInfo:RawConstPointer<VkPipelineLayoutCreateInfo>,
		pAllocator:RawConstPointer<VkAllocationCallbacks>, pPipelineLayout:RawPointer<VkPipelineLayout>) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkDestroyPipelineLayout")
typedef PFN_vkDestroyPipelineLayout = Callable<(device:VkDevice, pipelineLayout:VkPipelineLayout, pAllocator:RawConstPointer<VkAllocationCallbacks>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCreateSampler")
typedef PFN_vkCreateSampler = Callable<(device:VkDevice, pCreateInfo:RawConstPointer<VkSamplerCreateInfo>, pAllocator:RawConstPointer<VkAllocationCallbacks>,
		pSampler:RawPointer<VkSampler>) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkDestroySampler")
typedef PFN_vkDestroySampler = Callable<(device:VkDevice, sampler:VkSampler, pAllocator:RawConstPointer<VkAllocationCallbacks>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCreateDescriptorSetLayout")
typedef PFN_vkCreateDescriptorSetLayout = Callable<(device:VkDevice, pCreateInfo:RawConstPointer<VkDescriptorSetLayoutCreateInfo>,
		pAllocator:RawConstPointer<VkAllocationCallbacks>, pSetLayout:RawPointer<VkDescriptorSetLayout>) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkDestroyDescriptorSetLayout")
typedef PFN_vkDestroyDescriptorSetLayout = Callable<(device:VkDevice, descriptorSetLayout:VkDescriptorSetLayout,
		pAllocator:RawConstPointer<VkAllocationCallbacks>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCreateDescriptorPool")
typedef PFN_vkCreateDescriptorPool = Callable<(device:VkDevice, pCreateInfo:RawConstPointer<VkDescriptorPoolCreateInfo>,
		pAllocator:RawConstPointer<VkAllocationCallbacks>, pDescriptorPool:RawPointer<VkDescriptorPool>) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkDestroyDescriptorPool")
typedef PFN_vkDestroyDescriptorPool = Callable<(device:VkDevice, descriptorPool:VkDescriptorPool, pAllocator:RawConstPointer<VkAllocationCallbacks>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkResetDescriptorPool")
typedef PFN_vkResetDescriptorPool = Callable<(device:VkDevice, descriptorPool:VkDescriptorPool, flags:VkDescriptorPoolResetFlags) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkAllocateDescriptorSets")
typedef PFN_vkAllocateDescriptorSets = Callable<(device:VkDevice, pAllocateInfo:RawConstPointer<VkDescriptorSetAllocateInfo>,
		pDescriptorSets:RawPointer<VkDescriptorSet>) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkFreeDescriptorSets")
typedef PFN_vkFreeDescriptorSets = Callable<(device:VkDevice, descriptorPool:VkDescriptorPool, descriptorSetCount:UInt32,
		pDescriptorSets:RawConstPointer<VkDescriptorSet>) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkUpdateDescriptorSets")
typedef PFN_vkUpdateDescriptorSets = Callable<(device:VkDevice, descriptorWriteCount:UInt32, pDescriptorWrites:RawConstPointer<VkWriteDescriptorSet>,
		descriptorCopyCount:UInt32, pDescriptorCopies:RawConstPointer<VkCopyDescriptorSet>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCmdBindPipeline")
typedef PFN_vkCmdBindPipeline = Callable<(commandBuffer:VkCommandBuffer, pipelineBindPoint:VkPipelineBindPoint, pipeline:VkPipeline) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCmdBindDescriptorSets")
typedef PFN_vkCmdBindDescriptorSets = Callable<(commandBuffer:VkCommandBuffer, pipelineBindPoint:VkPipelineBindPoint, layout:VkPipelineLayout,
		firstSet:UInt32, descriptorSetCount:UInt32, pDescriptorSets:RawConstPointer<VkDescriptorSet>, dynamicOffsetCount:UInt32,
		pDynamicOffsets:RawConstPointer<UInt32>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCmdClearColorImage")
typedef PFN_vkCmdClearColorImage = Callable<(commandBuffer:VkCommandBuffer, image:VkImage, imageLayout:VkImageLayout,
		pColor:RawConstPointer<VkClearColorValue>, rangeCount:UInt32, pRanges:RawConstPointer<VkImageSubresourceRange>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCmdDispatch")
typedef PFN_vkCmdDispatch = Callable<(commandBuffer:VkCommandBuffer, groupCountX:UInt32, groupCountY:UInt32, groupCountZ:UInt32) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCmdDispatchIndirect")
typedef PFN_vkCmdDispatchIndirect = Callable<(commandBuffer:VkCommandBuffer, buffer:VkBuffer, offset:VkDeviceSize) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCmdSetEvent")
typedef PFN_vkCmdSetEvent = Callable<(commandBuffer:VkCommandBuffer, event:VkEvent, stageMask:VkPipelineStageFlags) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCmdResetEvent")
typedef PFN_vkCmdResetEvent = Callable<(commandBuffer:VkCommandBuffer, event:VkEvent, stageMask:VkPipelineStageFlags) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCmdWaitEvents")
typedef PFN_vkCmdWaitEvents = Callable<(commandBuffer:VkCommandBuffer, eventCount:UInt32, pEvents:RawConstPointer<VkEvent>, srcStageMask:VkPipelineStageFlags,
		dstStageMask:VkPipelineStageFlags, memoryBarrierCount:UInt32, pMemoryBarriers:RawConstPointer<VkMemoryBarrier>, bufferMemoryBarrierCount:UInt32,
		pBufferMemoryBarriers:RawConstPointer<VkBufferMemoryBarrier>, imageMemoryBarrierCount:UInt32,
		pImageMemoryBarriers:RawConstPointer<VkImageMemoryBarrier>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCmdPushConstants")
typedef PFN_vkCmdPushConstants = Callable<(commandBuffer:VkCommandBuffer, layout:VkPipelineLayout, stageFlags:VkShaderStageFlags, offset:UInt32, size:UInt32,
		pValues:RawConstPointer<Void>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCreateGraphicsPipelines")
typedef PFN_vkCreateGraphicsPipelines = Callable<(device:VkDevice, pipelineCache:VkPipelineCache, createInfoCount:UInt32,
		pCreateInfos:RawConstPointer<VkGraphicsPipelineCreateInfo>, pAllocator:RawConstPointer<VkAllocationCallbacks>,
		pPipelines:RawPointer<VkPipeline>) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCreateFramebuffer")
typedef PFN_vkCreateFramebuffer = Callable<(device:VkDevice, pCreateInfo:RawConstPointer<VkFramebufferCreateInfo>,
		pAllocator:RawConstPointer<VkAllocationCallbacks>, pFramebuffer:RawPointer<VkFramebuffer>) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkDestroyFramebuffer")
typedef PFN_vkDestroyFramebuffer = Callable<(device:VkDevice, framebuffer:VkFramebuffer, pAllocator:RawConstPointer<VkAllocationCallbacks>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCreateRenderPass")
typedef PFN_vkCreateRenderPass = Callable<(device:VkDevice, pCreateInfo:RawConstPointer<VkRenderPassCreateInfo>,
		pAllocator:RawConstPointer<VkAllocationCallbacks>, pRenderPass:RawPointer<VkRenderPass>) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkDestroyRenderPass")
typedef PFN_vkDestroyRenderPass = Callable<(device:VkDevice, renderPass:VkRenderPass, pAllocator:RawConstPointer<VkAllocationCallbacks>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkGetRenderAreaGranularity")
typedef PFN_vkGetRenderAreaGranularity = Callable<(device:VkDevice, renderPass:VkRenderPass, pGranularity:RawPointer<VkExtent2D>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCmdSetViewport")
typedef PFN_vkCmdSetViewport = Callable<(commandBuffer:VkCommandBuffer, firstViewport:UInt32, viewportCount:UInt32,
		pViewports:RawConstPointer<VkViewport>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCmdSetScissor")
typedef PFN_vkCmdSetScissor = Callable<(commandBuffer:VkCommandBuffer, firstScissor:UInt32, scissorCount:UInt32, pScissors:RawConstPointer<VkRect2D>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCmdSetLineWidth")
typedef PFN_vkCmdSetLineWidth = Callable<(commandBuffer:VkCommandBuffer, lineWidth:Float32) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCmdSetDepthBias")
typedef PFN_vkCmdSetDepthBias = Callable<(commandBuffer:VkCommandBuffer, depthBiasConstantFactor:Float32, depthBiasClamp:Float32,
		depthBiasSlopeFactor:Float32) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCmdSetBlendConstants")
typedef PFN_vkCmdSetBlendConstants = Callable<(commandBuffer:VkCommandBuffer, blendConstants:RawConstPointer<Float32> /**length 4*/) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCmdSetDepthBounds")
typedef PFN_vkCmdSetDepthBounds = Callable<(commandBuffer:VkCommandBuffer, minDepthBounds:Float32, maxDepthBounds:Float32) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCmdSetStencilCompareMask")
typedef PFN_vkCmdSetStencilCompareMask = Callable<(commandBuffer:VkCommandBuffer, faceMask:VkStencilFaceFlags, compareMask:UInt32) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCmdSetStencilWriteMask")
typedef PFN_vkCmdSetStencilWriteMask = Callable<(commandBuffer:VkCommandBuffer, faceMask:VkStencilFaceFlags, writeMask:UInt32) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCmdSetStencilReference")
typedef PFN_vkCmdSetStencilReference = Callable<(commandBuffer:VkCommandBuffer, faceMask:VkStencilFaceFlags, reference:UInt32) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCmdBindIndexBuffer")
typedef PFN_vkCmdBindIndexBuffer = Callable<(commandBuffer:VkCommandBuffer, buffer:VkBuffer, offset:VkDeviceSize, indexType:VkIndexType) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCmdBindVertexBuffers")
typedef PFN_vkCmdBindVertexBuffers = Callable<(commandBuffer:VkCommandBuffer, firstBinding:UInt32, bindingCount:UInt32, pBuffers:RawConstPointer<VkBuffer>,
		pOffsets:RawConstPointer<VkDeviceSize>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCmdDraw")
typedef PFN_vkCmdDraw = Callable<(commandBuffer:VkCommandBuffer, vertexCount:UInt32, instanceCount:UInt32, firstVertex:UInt32, firstInstance:UInt32) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCmdDrawIndexed")
typedef PFN_vkCmdDrawIndexed = Callable<(commandBuffer:VkCommandBuffer, indexCount:UInt32, instanceCount:UInt32, firstIndex:UInt32, vertexOffset:Int,
		firstInstance:UInt32) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCmdDrawIndirect")
typedef PFN_vkCmdDrawIndirect = Callable<(commandBuffer:VkCommandBuffer, buffer:VkBuffer, offset:VkDeviceSize, drawCount:UInt32, stride:UInt32) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCmdDrawIndexedIndirect")
typedef PFN_vkCmdDrawIndexedIndirect = Callable<(commandBuffer:VkCommandBuffer, buffer:VkBuffer, offset:VkDeviceSize, drawCount:UInt32, stride:UInt32) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCmdBlitImage")
typedef PFN_vkCmdBlitImage = Callable<(commandBuffer:VkCommandBuffer, srcImage:VkImage, srcImageLayout:VkImageLayout, dstImage:VkImage,
		dstImageLayout:VkImageLayout, regionCount:UInt32, pRegions:RawConstPointer<VkImageBlit>, filter:VkFilter) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCmdClearDepthStencilImage")
typedef PFN_vkCmdClearDepthStencilImage = Callable<(commandBuffer:VkCommandBuffer, image:VkImage, imageLayout:VkImageLayout,
		pDepthStencil:RawConstPointer<VkClearDepthStencilValue>, rangeCount:UInt32, pRanges:RawConstPointer<VkImageSubresourceRange>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCmdClearAttachments")
typedef PFN_vkCmdClearAttachments = Callable<(commandBuffer:VkCommandBuffer, attachmentCount:UInt32, pAttachments:RawConstPointer<VkClearAttachment>,
		rectCount:UInt32, pRects:RawConstPointer<VkClearRect>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCmdResolveImage")
typedef PFN_vkCmdResolveImage = Callable<(commandBuffer:VkCommandBuffer, srcImage:VkImage, srcImageLayout:VkImageLayout, dstImage:VkImage,
		dstImageLayout:VkImageLayout, regionCount:UInt32, pRegions:RawConstPointer<VkImageResolve>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCmdBeginRenderPass")
typedef PFN_vkCmdBeginRenderPass = Callable<(commandBuffer:VkCommandBuffer, pRenderPassBegin:RawConstPointer<VkRenderPassBeginInfo>,
		contents:VkSubpassContents) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCmdNextSubpass")
typedef PFN_vkCmdNextSubpass = Callable<(commandBuffer:VkCommandBuffer, contents:VkSubpassContents) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCmdEndRenderPass")
typedef PFN_vkCmdEndRenderPass = Callable<(commandBuffer:VkCommandBuffer) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("VkBindBufferMemoryInfo")
extern class VkBindBufferMemoryInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var buffer:VkBuffer;
	var memory:VkDeviceMemory;
	var memoryOffset:VkDeviceSize;
}

@:include("vulkan/vulkan_core.h")
@:native("VkBindImageMemoryInfo")
extern class VkBindImageMemoryInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var image:VkImage;
	var memory:VkDeviceMemory;
	var memoryOffset:VkDeviceSize;
}

@:include("vulkan/vulkan_core.h")
@:native("VkMemoryDedicatedRequirements")
extern class VkMemoryDedicatedRequirements {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var prefersDedicatedAllocation:VkBool32;
	var requiresDedicatedAllocation:VkBool32;
}

@:include("vulkan/vulkan_core.h")
@:native("VkMemoryDedicatedAllocateInfo")
extern class VkMemoryDedicatedAllocateInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var image:VkImage;
	var buffer:VkBuffer;
}

@:include("vulkan/vulkan_core.h")
@:native("VkMemoryAllocateFlagsInfo")
extern class VkMemoryAllocateFlagsInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var flags:VkMemoryAllocateFlags;
	var deviceMask:UInt32;
}

@:include("vulkan/vulkan_core.h")
@:native("VkDeviceGroupCommandBufferBeginInfo")
extern class VkDeviceGroupCommandBufferBeginInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var deviceMask:UInt32;
}

@:include("vulkan/vulkan_core.h")
@:native("VkDeviceGroupSubmitInfo")
extern class VkDeviceGroupSubmitInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var waitSemaphoreCount:UInt32;
	var pWaitSemaphoreDeviceIndices:RawConstPointer<UInt32>;
	var commandBufferCount:UInt32;
	var pCommandBufferDeviceMasks:RawConstPointer<UInt32>;
	var signalSemaphoreCount:UInt32;
	var pSignalSemaphoreDeviceIndices:RawConstPointer<UInt32>;
}

@:include("vulkan/vulkan_core.h")
@:native("VkDeviceGroupBindSparseInfo")
extern class VkDeviceGroupBindSparseInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var resourceDeviceIndex:UInt32;
	var memoryDeviceIndex:UInt32;
}

@:include("vulkan/vulkan_core.h")
@:native("VkBindBufferMemoryDeviceGroupInfo")
extern class VkBindBufferMemoryDeviceGroupInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var deviceIndexCount:UInt32;
	var pDeviceIndices:RawConstPointer<UInt32>;
}

@:include("vulkan/vulkan_core.h")
@:native("VkBindImageMemoryDeviceGroupInfo")
extern class VkBindImageMemoryDeviceGroupInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var deviceIndexCount:UInt32;
	var pDeviceIndices:RawConstPointer<UInt32>;
	var splitInstanceBindRegionCount:UInt32;
	var pSplitInstanceBindRegions:RawConstPointer<VkRect2D>;
}

@:include("vulkan/vulkan_core.h")
@:native("VkPhysicalDeviceGroupProperties")
extern class VkPhysicalDeviceGroupProperties {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var physicalDeviceCount:UInt32;

	/**
	 * length 32
	* **/
	var physicalDevices:RawPointer<VkPhysicalDevice>;

	var subsetAllocation:VkBool32;
}

@:include("vulkan/vulkan_core.h")
@:native("VkDeviceGroupDeviceCreateInfo")
extern class VkDeviceGroupDeviceCreateInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var physicalDeviceCount:UInt32;
	var pPhysicalDevices:RawConstPointer<VkPhysicalDevice>;
}

@:include("vulkan/vulkan_core.h")
@:native("VkBufferMemoryRequirementsInfo2")
extern class VkBufferMemoryRequirementsInfo2 {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var buffer:VkBuffer;
}

@:include("vulkan/vulkan_core.h")
@:native("VkImageMemoryRequirementsInfo2")
extern class VkImageMemoryRequirementsInfo2 {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var image:VkImage;
}

@:include("vulkan/vulkan_core.h")
@:native("VkImageSparseMemoryRequirementsInfo2")
extern class VkImageSparseMemoryRequirementsInfo2 {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var image:VkImage;
}

@:include("vulkan/vulkan_core.h")
@:native("VkMemoryRequirements2")
extern class VkMemoryRequirements2 {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var memoryRequirements:VkMemoryRequirements;
}

@:include("vulkan/vulkan_core.h")
@:native("VkSparseImageMemoryRequirements2")
extern class VkSparseImageMemoryRequirements2 {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var memoryRequirements:VkSparseImageMemoryRequirements;
}

@:include("vulkan/vulkan_core.h")
@:native("VkPhysicalDeviceFeatures2")
extern class VkPhysicalDeviceFeatures2 {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var features:VkPhysicalDeviceFeatures;
}

@:include("vulkan/vulkan_core.h")
@:native("VkPhysicalDeviceProperties2")
extern class VkPhysicalDeviceProperties2 {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var properties:VkPhysicalDeviceProperties;
}

@:include("vulkan/vulkan_core.h")
@:native("VkFormatProperties2")
extern class VkFormatProperties2 {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var formatProperties:VkFormatProperties;
}

@:include("vulkan/vulkan_core.h")
@:native("VkImageFormatProperties2")
extern class VkImageFormatProperties2 {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var imageFormatProperties:VkImageFormatProperties;
}

@:include("vulkan/vulkan_core.h")
@:native("VkPhysicalDeviceImageFormatInfo2")
extern class VkPhysicalDeviceImageFormatInfo2 {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var format:VkFormat;
	var type:VkImageType;
	var tiling:VkImageTiling;
	var usage:VkImageUsageFlags;
	var flags:VkImageCreateFlags;
}

@:include("vulkan/vulkan_core.h")
@:native("VkQueueFamilyProperties2")
extern class VkQueueFamilyProperties2 {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var queueFamilyProperties:VkQueueFamilyProperties;
}

@:include("vulkan/vulkan_core.h")
@:native("VkPhysicalDeviceMemoryProperties2")
extern class VkPhysicalDeviceMemoryProperties2 {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var memoryProperties:VkPhysicalDeviceMemoryProperties;
}

@:include("vulkan/vulkan_core.h")
@:native("VkSparseImageFormatProperties2")
extern class VkSparseImageFormatProperties2 {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var properties:VkSparseImageFormatProperties;
}

@:include("vulkan/vulkan_core.h")
@:native("VkPhysicalDeviceSparseImageFormatInfo2")
extern class VkPhysicalDeviceSparseImageFormatInfo2 {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var format:VkFormat;
	var type:VkImageType;
	var samples:VkSampleCountFlagBits;
	var usage:VkImageUsageFlags;
	var tiling:VkImageTiling;
}

@:include("vulkan/vulkan_core.h")
@:native("VkImageViewUsageCreateInfo")
extern class VkImageViewUsageCreateInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var usage:VkImageUsageFlags;
}

@:include("vulkan/vulkan_core.h")
@:native("VkPhysicalDeviceProtectedMemoryFeatures")
extern class VkPhysicalDeviceProtectedMemoryFeatures {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var protectedMemory:VkBool32;
}

@:include("vulkan/vulkan_core.h")
@:native("VkPhysicalDeviceProtectedMemoryProperties")
extern class VkPhysicalDeviceProtectedMemoryProperties {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var protectedNoFault:VkBool32;
}

@:include("vulkan/vulkan_core.h")
@:native("VkDeviceQueueInfo2")
extern class VkDeviceQueueInfo2 {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var flags:VkDeviceQueueCreateFlags;
	var queueFamilyIndex:UInt32;
	var queueIndex:UInt32;
}

@:include("vulkan/vulkan_core.h")
@:native("VkProtectedSubmitInfo")
extern class VkProtectedSubmitInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var protectedSubmit:VkBool32;
}

@:include("vulkan/vulkan_core.h")
@:native("VkBindImagePlaneMemoryInfo")
extern class VkBindImagePlaneMemoryInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var planeAspect:VkImageAspectFlagBits;
}

@:include("vulkan/vulkan_core.h")
@:native("VkImagePlaneMemoryRequirementsInfo")
extern class VkImagePlaneMemoryRequirementsInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var planeAspect:VkImageAspectFlagBits;
}

@:include("vulkan/vulkan_core.h")
@:native("VkExternalMemoryProperties")
extern class VkExternalMemoryProperties {
	@:haxe.warning("-WAll")
	public function new() {}
	var externalMemoryFeatures:VkExternalMemoryFeatureFlags;
	var exportFromImportedHandleTypes:VkExternalMemoryHandleTypeFlags;
	var compatibleHandleTypes:VkExternalMemoryHandleTypeFlags;
}

@:include("vulkan/vulkan_core.h")
@:native("VkPhysicalDeviceExternalImageFormatInfo")
extern class VkPhysicalDeviceExternalImageFormatInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var handleType:VkExternalMemoryHandleTypeFlagBits;
}

@:include("vulkan/vulkan_core.h")
@:native("VkExternalImageFormatProperties")
extern class VkExternalImageFormatProperties {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var externalMemoryProperties:VkExternalMemoryProperties;
}

@:include("vulkan/vulkan_core.h")
@:native("VkPhysicalDeviceExternalBufferInfo")
extern class VkPhysicalDeviceExternalBufferInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var flags:VkBufferCreateFlags;
	var usage:VkBufferUsageFlags;
	var handleType:VkExternalMemoryHandleTypeFlagBits;
}

@:include("vulkan/vulkan_core.h")
@:native("VkExternalBufferProperties")
extern class VkExternalBufferProperties {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var externalMemoryProperties:VkExternalMemoryProperties;
}

@:include("vulkan/vulkan_core.h")
@:native("VkPhysicalDeviceIDProperties")
extern class VkPhysicalDeviceIDProperties {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;

	/**
	 * length 16
	* **/
	var deviceUUID:RawPointer<UInt8>;

	/**
	 * length 16
	* **/
	var driverUUID:RawPointer<UInt8>;

	/**
	 * length 16
	* **/
	var deviceLUID:RawPointer<UInt8>;

	var deviceNodeMask:UInt32;
	var deviceLUIDValid:VkBool32;
}

@:include("vulkan/vulkan_core.h")
@:native("VkExternalMemoryImageCreateInfo")
extern class VkExternalMemoryImageCreateInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var handleTypes:VkExternalMemoryHandleTypeFlags;
}

@:include("vulkan/vulkan_core.h")
@:native("VkExternalMemoryBufferCreateInfo")
extern class VkExternalMemoryBufferCreateInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var handleTypes:VkExternalMemoryHandleTypeFlags;
}

@:include("vulkan/vulkan_core.h")
@:native("VkExportMemoryAllocateInfo")
extern class VkExportMemoryAllocateInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var handleTypes:VkExternalMemoryHandleTypeFlags;
}

@:include("vulkan/vulkan_core.h")
@:native("VkPhysicalDeviceExternalFenceInfo")
extern class VkPhysicalDeviceExternalFenceInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var handleType:VkExternalFenceHandleTypeFlagBits;
}

@:include("vulkan/vulkan_core.h")
@:native("VkExternalFenceProperties")
extern class VkExternalFenceProperties {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var exportFromImportedHandleTypes:VkExternalFenceHandleTypeFlags;
	var compatibleHandleTypes:VkExternalFenceHandleTypeFlags;
	var externalFenceFeatures:VkExternalFenceFeatureFlags;
}

@:include("vulkan/vulkan_core.h")
@:native("VkExportFenceCreateInfo")
extern class VkExportFenceCreateInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var handleTypes:VkExternalFenceHandleTypeFlags;
}

@:include("vulkan/vulkan_core.h")
@:native("VkExportSemaphoreCreateInfo")
extern class VkExportSemaphoreCreateInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var handleTypes:VkExternalSemaphoreHandleTypeFlags;
}

@:include("vulkan/vulkan_core.h")
@:native("VkPhysicalDeviceExternalSemaphoreInfo")
extern class VkPhysicalDeviceExternalSemaphoreInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var handleType:VkExternalSemaphoreHandleTypeFlagBits;
}

@:include("vulkan/vulkan_core.h")
@:native("VkExternalSemaphoreProperties")
extern class VkExternalSemaphoreProperties {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var exportFromImportedHandleTypes:VkExternalSemaphoreHandleTypeFlags;
	var compatibleHandleTypes:VkExternalSemaphoreHandleTypeFlags;
	var externalSemaphoreFeatures:VkExternalSemaphoreFeatureFlags;
}

@:include("vulkan/vulkan_core.h")
@:native("VkPhysicalDeviceSubgroupProperties")
extern class VkPhysicalDeviceSubgroupProperties {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var subgroupSize:UInt32;
	var supportedStages:VkShaderStageFlags;
	var supportedOperations:VkSubgroupFeatureFlags;
	var quadOperationsInAllStages:VkBool32;
}

@:include("vulkan/vulkan_core.h")
@:native("VkPhysicalDevice16BitStorageFeatures")
extern class VkPhysicalDevice16BitStorageFeatures {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var storageBuffer16BitAccess:VkBool32;
	var uniformAndStorageBuffer16BitAccess:VkBool32;
	var storagePushConstant16:VkBool32;
	var storageInputOutput16:VkBool32;
}

@:include("vulkan/vulkan_core.h")
@:native("VkPhysicalDeviceVariablePointersFeatures")
extern class VkPhysicalDeviceVariablePointersFeatures {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var variablePointersStorageBuffer:VkBool32;
	var variablePointers:VkBool32;
}

typedef VkPhysicalDeviceVariablePointerFeatures = VkPhysicalDeviceVariablePointersFeatures;

@:include("vulkan/vulkan_core.h")
@:native("VkDescriptorUpdateTemplateEntry")
extern class VkDescriptorUpdateTemplateEntry {
	@:haxe.warning("-WAll")
	public function new() {}
	var dstBinding:UInt32;
	var dstArrayElement:UInt32;
	var descriptorCount:UInt32;
	var descriptorType:VkDescriptorType;
	var offset:SizeT;
	var stride:SizeT;
}

@:include("vulkan/vulkan_core.h")
@:native("VkDescriptorUpdateTemplateCreateInfo")
extern class VkDescriptorUpdateTemplateCreateInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var flags:VkDescriptorUpdateTemplateCreateFlags;
	var descriptorUpdateEntryCount:UInt32;
	var pDescriptorUpdateEntries:RawConstPointer<VkDescriptorUpdateTemplateEntry>;
	var templateType:VkDescriptorUpdateTemplateType;
	var descriptorSetLayout:VkDescriptorSetLayout;
	var pipelineBindPoint:VkPipelineBindPoint;
	var pipelineLayout:VkPipelineLayout;
	var set:UInt32;
}

@:include("vulkan/vulkan_core.h")
@:native("VkPhysicalDeviceMaintenance3Properties")
extern class VkPhysicalDeviceMaintenance3Properties {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var maxPerSetDescriptors:UInt32;
	var maxMemoryAllocationSize:VkDeviceSize;
}

@:include("vulkan/vulkan_core.h")
@:native("VkDescriptorSetLayoutSupport")
extern class VkDescriptorSetLayoutSupport {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var supported:VkBool32;
}

@:include("vulkan/vulkan_core.h")
@:native("VkSamplerYcbcrConversionCreateInfo")
extern class VkSamplerYcbcrConversionCreateInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var format:VkFormat;
	var ycbcrModel:VkSamplerYcbcrModelConversion;
	var ycbcrRange:VkSamplerYcbcrRange;
	var components:VkComponentMapping;
	var xChromaOffset:VkChromaLocation;
	var yChromaOffset:VkChromaLocation;
	var chromaFilter:VkFilter;
	var forceExplicitReconstruction:VkBool32;
}

@:include("vulkan/vulkan_core.h")
@:native("VkSamplerYcbcrConversionInfo")
extern class VkSamplerYcbcrConversionInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	// var conversion:VkSamplerYcbcrConversion;
}

@:include("vulkan/vulkan_core.h")
@:native("VkPhysicalDeviceSamplerYcbcrConversionFeatures")
extern class VkPhysicalDeviceSamplerYcbcrConversionFeatures {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var samplerYcbcrConversion:VkBool32;
}

@:include("vulkan/vulkan_core.h")
@:native("VkSamplerYcbcrConversionImageFormatProperties")
extern class VkSamplerYcbcrConversionImageFormatProperties {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var combinedImageSamplerDescriptorCount:UInt32;
}

@:include("vulkan/vulkan_core.h")
@:native("VkDeviceGroupRenderPassBeginInfo")
extern class VkDeviceGroupRenderPassBeginInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var deviceMask:UInt32;
	var deviceRenderAreaCount:UInt32;
	var pDeviceRenderAreas:RawConstPointer<VkRect2D>;
}

@:include("vulkan/vulkan_core.h")
@:native("VkPhysicalDevicePointClippingProperties")
extern class VkPhysicalDevicePointClippingProperties {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var pointClippingBehavior:VkPointClippingBehavior;
}

@:include("vulkan/vulkan_core.h")
@:native("VkInputAttachmentAspectReference")
extern class VkInputAttachmentAspectReference {
	@:haxe.warning("-WAll")
	public function new() {}
	var subpass:UInt32;
	var inputAttachmentIndex:UInt32;
	var aspectMask:VkImageAspectFlags;
}

@:include("vulkan/vulkan_core.h")
@:native("VkRenderPassInputAttachmentAspectCreateInfo")
extern class VkRenderPassInputAttachmentAspectCreateInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var aspectReferenceCount:UInt32;
	var pAspectReferences:RawConstPointer<VkInputAttachmentAspectReference>;
}

@:include("vulkan/vulkan_core.h")
@:native("VkPipelineTessellationDomainOriginStateCreateInfo")
extern class VkPipelineTessellationDomainOriginStateCreateInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var domainOrigin:VkTessellationDomainOrigin;
}

@:include("vulkan/vulkan_core.h")
@:native("VkRenderPassMultiviewCreateInfo")
extern class VkRenderPassMultiviewCreateInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var subpassCount:UInt32;
	var pViewMasks:RawConstPointer<UInt32>;
	var dependencyCount:UInt32;
	var pViewOffsets:RawConstPointer<Int>;
	var correlationMaskCount:UInt32;
	var pCorrelationMasks:RawConstPointer<UInt32>;
}

@:include("vulkan/vulkan_core.h")
@:native("VkPhysicalDeviceMultiviewFeatures")
extern class VkPhysicalDeviceMultiviewFeatures {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var multiview:VkBool32;
	var multiviewGeometryShader:VkBool32;
	var multiviewTessellationShader:VkBool32;
}

@:include("vulkan/vulkan_core.h")
@:native("VkPhysicalDeviceMultiviewProperties")
extern class VkPhysicalDeviceMultiviewProperties {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var maxMultiviewViewCount:UInt32;
	var maxMultiviewInstanceIndex:UInt32;
}

@:include("vulkan/vulkan_core.h")
@:native("VkPhysicalDeviceShaderDrawParametersFeatures")
extern class VkPhysicalDeviceShaderDrawParametersFeatures {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var shaderDrawParameters:VkBool32;
}

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkEnumerateInstanceVersion")
typedef PFN_vkEnumerateInstanceVersion = Callable<(pApiVersion:RawPointer<UInt32>) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkBindBufferMemory2")
typedef PFN_vkBindBufferMemory2 = Callable<(device:VkDevice, bindInfoCount:UInt32, pBindInfos:RawConstPointer<VkBindBufferMemoryInfo>) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkBindImageMemory2")
typedef PFN_vkBindImageMemory2 = Callable<(device:VkDevice, bindInfoCount:UInt32, pBindInfos:RawConstPointer<VkBindImageMemoryInfo>) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkGetDeviceGroupPeerMemoryFeatures")
typedef PFN_vkGetDeviceGroupPeerMemoryFeatures = Callable<(device:VkDevice, heapIndex:UInt32, localDeviceIndex:UInt32, remoteDeviceIndex:UInt32,
		pPeerMemoryFeatures:RawPointer<VkPeerMemoryFeatureFlags>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCmdSetDeviceMask")
typedef PFN_vkCmdSetDeviceMask = Callable<(commandBuffer:VkCommandBuffer, deviceMask:UInt32) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkEnumeratePhysicalDeviceGroups")
typedef PFN_vkEnumeratePhysicalDeviceGroups = Callable<(instance:VkInstance, pPhysicalDeviceGroupCount:RawConstPointer<UInt32>,
		pPhysicalDeviceGroupProperties:RawPointer<VkPhysicalDeviceGroupProperties>) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkGetImageMemoryRequirements2")
typedef PFN_vkGetImageMemoryRequirements2 = Callable<(device:VkDevice, pInfo:RawConstPointer<VkImageMemoryRequirementsInfo2>,
		pMemoryRequirements:RawPointer<VkMemoryRequirements2>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkGetBufferMemoryRequirements2")
typedef PFN_vkGetBufferMemoryRequirements2 = Callable<(device:VkDevice, pInfo:RawConstPointer<VkBufferMemoryRequirementsInfo2>,
		pMemoryRequirements:RawPointer<VkMemoryRequirements2>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkGetImageSparseMemoryRequirements2")
typedef PFN_vkGetImageSparseMemoryRequirements2 = Callable<(device:VkDevice, pInfo:RawConstPointer<VkImageSparseMemoryRequirementsInfo2>,
		pSparseMemoryRequirementCount:RawConstPointer<UInt32>, pSparseMemoryRequirements:RawPointer<VkSparseImageMemoryRequirements2>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkGetPhysicalDeviceFeatures2")
typedef PFN_vkGetPhysicalDeviceFeatures2 = Callable<(physicalDevice:VkPhysicalDevice, pFeatures:RawPointer<VkPhysicalDeviceFeatures2>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkGetPhysicalDeviceProperties2")
typedef PFN_vkGetPhysicalDeviceProperties2 = Callable<(physicalDevice:VkPhysicalDevice, pProperties:RawPointer<VkPhysicalDeviceProperties2>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkGetPhysicalDeviceFormatProperties2")
typedef PFN_vkGetPhysicalDeviceFormatProperties2 = Callable<(physicalDevice:VkPhysicalDevice, format:VkFormat,
		pFormatProperties:RawPointer<VkFormatProperties2>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkGetPhysicalDeviceImageFormatProperties2")
typedef PFN_vkGetPhysicalDeviceImageFormatProperties2 = Callable<(physicalDevice:VkPhysicalDevice,
		pImageFormatInfo:RawConstPointer<VkPhysicalDeviceImageFormatInfo2>, pImageFormatProperties:RawPointer<VkImageFormatProperties2>) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkGetPhysicalDeviceQueueFamilyProperties2")
typedef PFN_vkGetPhysicalDeviceQueueFamilyProperties2 = Callable<(physicalDevice:VkPhysicalDevice, pQueueFamilyPropertyCount:RawConstPointer<UInt32>,
		pQueueFamilyProperties:RawPointer<VkQueueFamilyProperties2>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkGetPhysicalDeviceMemoryProperties2")
typedef PFN_vkGetPhysicalDeviceMemoryProperties2 = Callable<(physicalDevice:VkPhysicalDevice,
		pMemoryProperties:RawPointer<VkPhysicalDeviceMemoryProperties2>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkGetPhysicalDeviceSparseImageFormatProperties2")
typedef PFN_vkGetPhysicalDeviceSparseImageFormatProperties2 = Callable<(physicalDevice:VkPhysicalDevice,
		pFormatInfo:RawConstPointer<VkPhysicalDeviceSparseImageFormatInfo2>, pPropertyCount:RawConstPointer<UInt32>,
		pProperties:RawPointer<VkSparseImageFormatProperties2>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkTrimCommandPool")
typedef PFN_vkTrimCommandPool = Callable<(device:VkDevice, commandPool:VkCommandPool, flags:VkCommandPoolTrimFlags) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkGetDeviceQueue2")
typedef PFN_vkGetDeviceQueue2 = Callable<(device:VkDevice, pQueueInfo:RawConstPointer<VkDeviceQueueInfo2>, pQueue:RawPointer<VkQueue>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkGetPhysicalDeviceExternalBufferProperties")
typedef PFN_vkGetPhysicalDeviceExternalBufferProperties = Callable<(physicalDevice:VkPhysicalDevice,
		pExternalBufferInfo:RawConstPointer<VkPhysicalDeviceExternalBufferInfo>, pExternalBufferProperties:RawPointer<VkExternalBufferProperties>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkGetPhysicalDeviceExternalFenceProperties")
typedef PFN_vkGetPhysicalDeviceExternalFenceProperties = Callable<(physicalDevice:VkPhysicalDevice,
		pExternalFenceInfo:RawConstPointer<VkPhysicalDeviceExternalFenceInfo>, pExternalFenceProperties:RawPointer<VkExternalFenceProperties>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkGetPhysicalDeviceExternalSemaphoreProperties")
typedef PFN_vkGetPhysicalDeviceExternalSemaphoreProperties = Callable<(physicalDevice:VkPhysicalDevice,
		pExternalSemaphoreInfo:RawConstPointer<VkPhysicalDeviceExternalSemaphoreInfo>,
		pExternalSemaphoreProperties:RawPointer<VkExternalSemaphoreProperties>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCmdDispatchBase")
typedef PFN_vkCmdDispatchBase = Callable<(commandBuffer:VkCommandBuffer, baseGroupX:UInt32, baseGroupY:UInt32, baseGroupZ:UInt32, groupCountX:UInt32,
		groupCountY:UInt32, groupCountZ:UInt32) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCreateDescriptorUpdateTemplate")
typedef PFN_vkCreateDescriptorUpdateTemplate = Callable<(device:VkDevice, pCreateInfo:RawConstPointer<VkDescriptorUpdateTemplateCreateInfo>,
		pAllocator:RawConstPointer<VkAllocationCallbacks>, pDescriptorUpdateTemplate:RawPointer<VkDescriptorUpdateTemplate>) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkDestroyDescriptorUpdateTemplate")
typedef PFN_vkDestroyDescriptorUpdateTemplate = Callable<(device:VkDevice, descriptorUpdateTemplate:VkDescriptorUpdateTemplate,
		pAllocator:RawConstPointer<VkAllocationCallbacks>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkUpdateDescriptorSetWithTemplate")
typedef PFN_vkUpdateDescriptorSetWithTemplate = Callable<(device:VkDevice, descriptorSet:VkDescriptorSet, descriptorUpdateTemplate:VkDescriptorUpdateTemplate,
		pData:RawConstPointer<Void>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkGetDescriptorSetLayoutSupport")
typedef PFN_vkGetDescriptorSetLayoutSupport = Callable<(device:VkDevice, pCreateInfo:RawConstPointer<VkDescriptorSetLayoutCreateInfo>,
		pSupport:RawPointer<VkDescriptorSetLayoutSupport>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCreateSamplerYcbcrConversion")
typedef PFN_vkCreateSamplerYcbcrConversion = Callable<(device:VkDevice, pCreateInfo:RawConstPointer<VkSamplerYcbcrConversionCreateInfo>,
		pAllocator:RawConstPointer<VkAllocationCallbacks>, pYcbcrConversion:RawPointer<VkSamplerYcbcrConversion>) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkDestroySamplerYcbcrConversion")
typedef PFN_vkDestroySamplerYcbcrConversion = Callable<(device:VkDevice, ycbcrConversion:VkSamplerYcbcrConversion,
		pAllocator:RawConstPointer<VkAllocationCallbacks>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("VkConformanceVersion")
extern class VkConformanceVersion {
	@:haxe.warning("-WAll")
	public function new() {}
	var major:UInt8;
	var minor:UInt8;
	var subminor:UInt8;
	var patch:UInt8;
}

@:include("vulkan/vulkan_core.h")
@:native("VkPhysicalDeviceDriverProperties")
extern class VkPhysicalDeviceDriverProperties {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawPointer<cpp.Void>;
	var driverID:VkDriverId;

	/**
	 * length 256
	* **/
	var driverName:RawPointer<cpp.Char>;

	/**
	 * length 256
	* **/
	var driverInfo:RawPointer<cpp.Char>;

	var conformanceVersion:VkConformanceVersion;
}

@:include("vulkan/vulkan_core.h")
@:native("VkPhysicalDeviceVulkan11Features")
extern class VkPhysicalDeviceVulkan11Features {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawPointer<cpp.Void>;
	var storageBuffer16BitAccess:VkBool32;
	var uniformAndStorageBuffer16BitAccess:VkBool32;
	var storagePushConstant16:VkBool32;
	var storageInputOutput16:VkBool32;
	var multiview:VkBool32;
	var multiviewGeometryShader:VkBool32;
	var multiviewTessellationShader:VkBool32;
	var variablePointersStorageBuffer:VkBool32;
	var variablePointers:VkBool32;
	var protectedMemory:VkBool32;
	var samplerYcbcrConversion:VkBool32;
	var shaderDrawParameters:VkBool32;
}

@:include("vulkan/vulkan_core.h")
@:native("VkPhysicalDeviceVulkan11Properties")
extern class VkPhysicalDeviceVulkan11Properties {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawPointer<cpp.Void>;

	/**
	 * length 16
	* **/
	var deviceUUID:RawPointer<UInt8>;

	/**
	 * length 16
	* **/
	var driverUUID:RawPointer<UInt8>;

	/**
	 * length 8
	* **/
	var deviceLUID:RawPointer<UInt8>;

	var deviceNodeMask:UInt32;
	var deviceLUIDValid:VkBool32;
	var subgroupSize:UInt32;
	var subgroupSupportedStages:VkShaderStageFlags;
	var subgroupSupportedOperations:VkSubgroupFeatureFlags;
	var subgroupQuadOperationsInAllStages:VkBool32;
	var pointClippingBehavior:VkPointClippingBehavior;
	var maxMultiviewViewCount:UInt32;
	var maxMultiviewInstanceIndex:UInt32;
	var protectedNoFault:VkBool32;
	var maxPerSetDescriptors:UInt32;
	var maxMemoryAllocationSize:VkDeviceSize;
}

@:include("vulkan/vulkan_core.h")
@:native("VkPhysicalDeviceVulkan12Features")
extern class VkPhysicalDeviceVulkan12Features {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawPointer<cpp.Void>;
	var samplerMirrorClampToEdge:VkBool32;
	var drawIndirectCount:VkBool32;
	var storageBuffer8BitAccess:VkBool32;
	var uniformAndStorageBuffer8BitAccess:VkBool32;
	var storagePushConstant8:VkBool32;
	var shaderBufferInt64Atomics:VkBool32;
	var shaderSharedInt64Atomics:VkBool32;
	var shaderFloat16:VkBool32;
	var shaderInt8:VkBool32;
	var descriptorIndexing:VkBool32;
	var shaderInputAttachmentArrayDynamicIndexing:VkBool32;
	var shaderUniformTexelBufferArrayDynamicIndexing:VkBool32;
	var shaderStorageTexelBufferArrayDynamicIndexing:VkBool32;
	var shaderUniformBufferArrayNonUniformIndexing:VkBool32;
	var shaderSampledImageArrayNonUniformIndexing:VkBool32;
	var shaderStorageBufferArrayNonUniformIndexing:VkBool32;
	var shaderStorageImageArrayNonUniformIndexing:VkBool32;
	var shaderInputAttachmentArrayNonUniformIndexing:VkBool32;
	var shaderUniformTexelBufferArrayNonUniformIndexing:VkBool32;
	var shaderStorageTexelBufferArrayNonUniformIndexing:VkBool32;
	var descriptorBindingUniformBufferUpdateAfterBind:VkBool32;
	var descriptorBindingSampledImageUpdateAfterBind:VkBool32;
	var descriptorBindingStorageImageUpdateAfterBind:VkBool32;
	var descriptorBindingStorageBufferUpdateAfterBind:VkBool32;
	var descriptorBindingUniformTexelBufferUpdateAfterBind:VkBool32;
	var descriptorBindingStorageTexelBufferUpdateAfterBind:VkBool32;
	var descriptorBindingUpdateUnusedWhilePending:VkBool32;
	var descriptorBindingPartiallyBound:VkBool32;
	var descriptorBindingVariableDescriptorCount:VkBool32;
	var runtimeDescriptorArray:VkBool32;
	var samplerFilterMinmax:VkBool32;
	var scalarBlockLayout:VkBool32;
	var imagelessFramebuffer:VkBool32;
	var uniformBufferStandardLayout:VkBool32;
	var shaderSubgroupExtendedTypes:VkBool32;
	var separateDepthStencilLayouts:VkBool32;
	var hostQueryReset:VkBool32;
	var timelineSemaphore:VkBool32;
	var bufferDeviceAddress:VkBool32;
	var bufferDeviceAddressCaptureReplay:VkBool32;
	var bufferDeviceAddressMultiDevice:VkBool32;
	var vulkanMemoryModel:VkBool32;
	var vulkanMemoryModelDeviceScope:VkBool32;
	var vulkanMemoryModelAvailabilityVisibilityChains:VkBool32;
	var shaderOutputViewportIndex:VkBool32;
	var shaderOutputLayer:VkBool32;
	var subgroupBroadcastDynamicId:VkBool32;
}

@:include("vulkan/vulkan_core.h")
@:native("VkPhysicalDeviceVulkan12Properties")
extern class VkPhysicalDeviceVulkan12Properties {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawPointer<cpp.Void>;
	var driverID:VkDriverId;

	/**
	 * 256
	* **/
	var driverName:RawPointer<cpp.Char>;

	/**
	 * 256
	* **/
	var driverInfo:RawPointer<cpp.Char>;

	var conformanceVersion:VkConformanceVersion;
	var denormBehaviorIndependence:VkShaderFloatControlsIndependence;
	var roundingModeIndependence:VkShaderFloatControlsIndependence;
	var shaderSignedZeroInfNanPreserveFloat16:VkBool32;
	var shaderSignedZeroInfNanPreserveFloat32:VkBool32;
	var shaderSignedZeroInfNanPreserveFloat64:VkBool32;
	var shaderDenormPreserveFloat16:VkBool32;
	var shaderDenormPreserveFloat32:VkBool32;
	var shaderDenormPreserveFloat64:VkBool32;
	var shaderDenormFlushToZeroFloat16:VkBool32;
	var shaderDenormFlushToZeroFloat32:VkBool32;
	var shaderDenormFlushToZeroFloat64:VkBool32;
	var shaderRoundingModeRTEFloat16:VkBool32;
	var shaderRoundingModeRTEFloat32:VkBool32;
	var shaderRoundingModeRTEFloat64:VkBool32;
	var shaderRoundingModeRTZFloat16:VkBool32;
	var shaderRoundingModeRTZFloat32:VkBool32;
	var shaderRoundingModeRTZFloat64:VkBool32;
	var maxUpdateAfterBindDescriptorsInAllPools:UInt32;
	var shaderUniformBufferArrayNonUniformIndexingNative:VkBool32;
	var shaderSampledImageArrayNonUniformIndexingNative:VkBool32;
	var shaderStorageBufferArrayNonUniformIndexingNative:VkBool32;
	var shaderStorageImageArrayNonUniformIndexingNative:VkBool32;
	var shaderInputAttachmentArrayNonUniformIndexingNative:VkBool32;
	var robustBufferAccessUpdateAfterBind:VkBool32;
	var quadDivergentImplicitLod:VkBool32;
	var maxPerStageDescriptorUpdateAfterBindSamplers:UInt32;
	var maxPerStageDescriptorUpdateAfterBindUniformBuffers:UInt32;
	var maxPerStageDescriptorUpdateAfterBindStorageBuffers:UInt32;
	var maxPerStageDescriptorUpdateAfterBindSampledImages:UInt32;
	var maxPerStageDescriptorUpdateAfterBindStorageImages:UInt32;
	var maxPerStageDescriptorUpdateAfterBindInputAttachments:UInt32;
	var maxPerStageUpdateAfterBindResources:UInt32;
	var maxDescriptorSetUpdateAfterBindSamplers:UInt32;
	var maxDescriptorSetUpdateAfterBindUniformBuffers:UInt32;
	var maxDescriptorSetUpdateAfterBindUniformBuffersDynamic:UInt32;
	var maxDescriptorSetUpdateAfterBindStorageBuffers:UInt32;
	var maxDescriptorSetUpdateAfterBindStorageBuffersDynamic:UInt32;
	var maxDescriptorSetUpdateAfterBindSampledImages:UInt32;
	var maxDescriptorSetUpdateAfterBindStorageImages:UInt32;
	var maxDescriptorSetUpdateAfterBindInputAttachments:UInt32;
	var supportedDepthResolveModes:VkResolveModeFlags;
	var supportedStencilResolveModes:VkResolveModeFlags;
	var independentResolveNone:VkBool32;
	var independentResolve:VkBool32;
	var filterMinmaxSingleComponentFormats:VkBool32;
	var filterMinmaxImageComponentMapping:VkBool32;
	var maxTimelineSemaphoreValueDifference:UInt64;
	var framebufferIntegerColorSampleCounts:VkSampleCountFlags;
}

@:include("vulkan/vulkan_core.h")
@:native("VkImageFormatListCreateInfo")
extern class VkImageFormatListCreateInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var viewFormatCount:UInt32;
	var pViewFormats:RawConstPointer<VkFormat>;
}

@:include("vulkan/vulkan_core.h")
@:native("VkPhysicalDeviceVulkanMemoryModelFeatures")
extern class VkPhysicalDeviceVulkanMemoryModelFeatures {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawPointer<cpp.Void>;
	var vulkanMemoryModel:VkBool32;
	var vulkanMemoryModelDeviceScope:VkBool32;
	var vulkanMemoryModelAvailabilityVisibilityChains:VkBool32;
}

@:include("vulkan/vulkan_core.h")
@:native("VkPhysicalDeviceHostQueryResetFeatures")
extern class VkPhysicalDeviceHostQueryResetFeatures {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawPointer<cpp.Void>;
	var hostQueryReset:VkBool32;
}

@:include("vulkan/vulkan_core.h")
@:native("VkPhysicalDeviceTimelineSemaphoreFeatures")
extern class VkPhysicalDeviceTimelineSemaphoreFeatures {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawPointer<cpp.Void>;
	var timelineSemaphore:VkBool32;
}

@:include("vulkan/vulkan_core.h")
@:native("VkPhysicalDeviceTimelineSemaphoreProperties")
extern class VkPhysicalDeviceTimelineSemaphoreProperties {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawPointer<cpp.Void>;
	var maxTimelineSemaphoreValueDifference:UInt64;
}

@:include("vulkan/vulkan_core.h")
@:native("VkSemaphoreTypeCreateInfo")
extern class VkSemaphoreTypeCreateInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var semaphoreType:VkSemaphoreType;
	var initialValue:UInt64;
}

@:include("vulkan/vulkan_core.h")
@:native("VkTimelineSemaphoreSubmitInfo")
extern class VkTimelineSemaphoreSubmitInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var waitSemaphoreValueCount:UInt32;
	var pWaitSemaphoreValues:RawConstPointer<UInt64>;
	var signalSemaphoreValueCount:UInt32;
	var pSignalSemaphoreValues:RawConstPointer<UInt64>;
}

@:include("vulkan/vulkan_core.h")
@:native("VkSemaphoreWaitInfo")
extern class VkSemaphoreWaitInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var flags:VkSemaphoreWaitFlags;
	var semaphoreCount:UInt32;
	var pSemaphores:RawConstPointer<VkSemaphore>;
	var pValues:RawConstPointer<UInt64>;
}

@:include("vulkan/vulkan_core.h")
@:native("VkSemaphoreSignalInfo")
extern class VkSemaphoreSignalInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var semaphore:VkSemaphore;
	var value:UInt64;
}

@:include("vulkan/vulkan_core.h")
@:native("VkPhysicalDeviceBufferDeviceAddressFeatures")
extern class VkPhysicalDeviceBufferDeviceAddressFeatures {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawPointer<cpp.Void>;
	var bufferDeviceAddress:VkBool32;
	var bufferDeviceAddressCaptureReplay:VkBool32;
	var bufferDeviceAddressMultiDevice:VkBool32;
}

@:include("vulkan/vulkan_core.h")
@:native("VkBufferDeviceAddressInfo")
extern class VkBufferDeviceAddressInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var buffer:VkBuffer;
}

@:include("vulkan/vulkan_core.h")
@:native("VkBufferOpaqueCaptureAddressCreateInfo")
extern class VkBufferOpaqueCaptureAddressCreateInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var opaqueCaptureAddress:UInt64;
}

@:include("vulkan/vulkan_core.h")
@:native("VkMemoryOpaqueCaptureAddressAllocateInfo")
extern class VkMemoryOpaqueCaptureAddressAllocateInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var opaqueCaptureAddress:UInt64;
}

@:include("vulkan/vulkan_core.h")
@:native("VkDeviceMemoryOpaqueCaptureAddressInfo")
extern class VkDeviceMemoryOpaqueCaptureAddressInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var memory:VkDeviceMemory;
}

@:include("vulkan/vulkan_core.h")
@:native("VkPhysicalDevice8BitStorageFeatures")
extern class VkPhysicalDevice8BitStorageFeatures {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawPointer<cpp.Void>;
	var storageBuffer8BitAccess:VkBool32;
	var uniformAndStorageBuffer8BitAccess:VkBool32;
	var storagePushConstant8:VkBool32;
}

@:include("vulkan/vulkan_core.h")
@:native("VkPhysicalDeviceShaderAtomicInt64Features")
extern class VkPhysicalDeviceShaderAtomicInt64Features {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawPointer<cpp.Void>;
	var shaderBufferInt64Atomics:VkBool32;
	var shaderSharedInt64Atomics:VkBool32;
}

@:include("vulkan/vulkan_core.h")
@:native("VkPhysicalDeviceShaderFloat16Int8Features")
extern class VkPhysicalDeviceShaderFloat16Int8Features {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawPointer<cpp.Void>;
	var shaderFloat16:VkBool32;
	var shaderInt8:VkBool32;
}

@:include("vulkan/vulkan_core.h")
@:native("VkPhysicalDeviceFloatControlsProperties")
extern class VkPhysicalDeviceFloatControlsProperties {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawPointer<cpp.Void>;
	var denormBehaviorIndependence:VkShaderFloatControlsIndependence;
	var roundingModeIndependence:VkShaderFloatControlsIndependence;
	var shaderSignedZeroInfNanPreserveFloat16:VkBool32;
	var shaderSignedZeroInfNanPreserveFloat32:VkBool32;
	var shaderSignedZeroInfNanPreserveFloat64:VkBool32;
	var shaderDenormPreserveFloat16:VkBool32;
	var shaderDenormPreserveFloat32:VkBool32;
	var shaderDenormPreserveFloat64:VkBool32;
	var shaderDenormFlushToZeroFloat16:VkBool32;
	var shaderDenormFlushToZeroFloat32:VkBool32;
	var shaderDenormFlushToZeroFloat64:VkBool32;
	var shaderRoundingModeRTEFloat16:VkBool32;
	var shaderRoundingModeRTEFloat32:VkBool32;
	var shaderRoundingModeRTEFloat64:VkBool32;
	var shaderRoundingModeRTZFloat16:VkBool32;
	var shaderRoundingModeRTZFloat32:VkBool32;
	var shaderRoundingModeRTZFloat64:VkBool32;
}

@:include("vulkan/vulkan_core.h")
@:native("VkDescriptorSetLayoutBindingFlagsCreateInfo")
extern class VkDescriptorSetLayoutBindingFlagsCreateInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var bindingCount:UInt32;
	var pBindingFlags:RawConstPointer<VkDescriptorBindingFlags>;
}

@:include("vulkan/vulkan_core.h")
@:native("VkPhysicalDeviceDescriptorIndexingFeatures")
extern class VkPhysicalDeviceDescriptorIndexingFeatures {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawPointer<cpp.Void>;
	var shaderInputAttachmentArrayDynamicIndexing:VkBool32;
	var shaderUniformTexelBufferArrayDynamicIndexing:VkBool32;
	var shaderStorageTexelBufferArrayDynamicIndexing:VkBool32;
	var shaderUniformBufferArrayNonUniformIndexing:VkBool32;
	var shaderSampledImageArrayNonUniformIndexing:VkBool32;
	var shaderStorageBufferArrayNonUniformIndexing:VkBool32;
	var shaderStorageImageArrayNonUniformIndexing:VkBool32;
	var shaderInputAttachmentArrayNonUniformIndexing:VkBool32;
	var shaderUniformTexelBufferArrayNonUniformIndexing:VkBool32;
	var shaderStorageTexelBufferArrayNonUniformIndexing:VkBool32;
	var descriptorBindingUniformBufferUpdateAfterBind:VkBool32;
	var descriptorBindingSampledImageUpdateAfterBind:VkBool32;
	var descriptorBindingStorageImageUpdateAfterBind:VkBool32;
	var descriptorBindingStorageBufferUpdateAfterBind:VkBool32;
	var descriptorBindingUniformTexelBufferUpdateAfterBind:VkBool32;
	var descriptorBindingStorageTexelBufferUpdateAfterBind:VkBool32;
	var descriptorBindingUpdateUnusedWhilePending:VkBool32;
	var descriptorBindingPartiallyBound:VkBool32;
	var descriptorBindingVariableDescriptorCount:VkBool32;
	var runtimeDescriptorArray:VkBool32;
}

@:include("vulkan/vulkan_core.h")
@:native("VkPhysicalDeviceDescriptorIndexingProperties")
extern class VkPhysicalDeviceDescriptorIndexingProperties {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawPointer<cpp.Void>;
	var maxUpdateAfterBindDescriptorsInAllPools:UInt32;
	var shaderUniformBufferArrayNonUniformIndexingNative:VkBool32;
	var shaderSampledImageArrayNonUniformIndexingNative:VkBool32;
	var shaderStorageBufferArrayNonUniformIndexingNative:VkBool32;
	var shaderStorageImageArrayNonUniformIndexingNative:VkBool32;
	var shaderInputAttachmentArrayNonUniformIndexingNative:VkBool32;
	var robustBufferAccessUpdateAfterBind:VkBool32;
	var quadDivergentImplicitLod:VkBool32;
	var maxPerStageDescriptorUpdateAfterBindSamplers:UInt32;
	var maxPerStageDescriptorUpdateAfterBindUniformBuffers:UInt32;
	var maxPerStageDescriptorUpdateAfterBindStorageBuffers:UInt32;
	var maxPerStageDescriptorUpdateAfterBindSampledImages:UInt32;
	var maxPerStageDescriptorUpdateAfterBindStorageImages:UInt32;
	var maxPerStageDescriptorUpdateAfterBindInputAttachments:UInt32;
	var maxPerStageUpdateAfterBindResources:UInt32;
	var maxDescriptorSetUpdateAfterBindSamplers:UInt32;
	var maxDescriptorSetUpdateAfterBindUniformBuffers:UInt32;
	var maxDescriptorSetUpdateAfterBindUniformBuffersDynamic:UInt32;
	var maxDescriptorSetUpdateAfterBindStorageBuffers:UInt32;
	var maxDescriptorSetUpdateAfterBindStorageBuffersDynamic:UInt32;
	var maxDescriptorSetUpdateAfterBindSampledImages:UInt32;
	var maxDescriptorSetUpdateAfterBindStorageImages:UInt32;
	var maxDescriptorSetUpdateAfterBindInputAttachments:UInt32;
}

@:include("vulkan/vulkan_core.h")
@:native("VkDescriptorSetVariableDescriptorCountAllocateInfo")
extern class VkDescriptorSetVariableDescriptorCountAllocateInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var descriptorSetCount:UInt32;
	var pDescriptorCounts:RawConstPointer<UInt32>;
}

@:include("vulkan/vulkan_core.h")
@:native("VkDescriptorSetVariableDescriptorCountLayoutSupport")
extern class VkDescriptorSetVariableDescriptorCountLayoutSupport {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawPointer<cpp.Void>;
	var maxVariableDescriptorCount:UInt32;
}

@:include("vulkan/vulkan_core.h")
@:native("VkPhysicalDeviceScalarBlockLayoutFeatures")
extern class VkPhysicalDeviceScalarBlockLayoutFeatures {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawPointer<cpp.Void>;
	var scalarBlockLayout:VkBool32;
}

@:include("vulkan/vulkan_core.h")
@:native("VkSamplerReductionModeCreateInfo")
extern class VkSamplerReductionModeCreateInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var reductionMode:VkSamplerReductionMode;
}

@:include("vulkan/vulkan_core.h")
@:native("VkPhysicalDeviceSamplerFilterMinmaxProperties")
extern class VkPhysicalDeviceSamplerFilterMinmaxProperties {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawPointer<cpp.Void>;
	var filterMinmaxSingleComponentFormats:VkBool32;
	var filterMinmaxImageComponentMapping:VkBool32;
}

@:include("vulkan/vulkan_core.h")
@:native("VkPhysicalDeviceUniformBufferStandardLayoutFeatures")
extern class VkPhysicalDeviceUniformBufferStandardLayoutFeatures {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawPointer<cpp.Void>;
	var uniformBufferStandardLayout:VkBool32;
}

@:include("vulkan/vulkan_core.h")
@:native("VkPhysicalDeviceShaderSubgroupExtendedTypesFeatures")
extern class VkPhysicalDeviceShaderSubgroupExtendedTypesFeatures {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawPointer<cpp.Void>;
	var shaderSubgroupExtendedTypes:VkBool32;
}

@:include("vulkan/vulkan_core.h")
@:native("VkAttachmentDescription2")
extern class VkAttachmentDescription2 {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var flags:VkAttachmentDescriptionFlags;
	var format:VkFormat;
	var samples:VkSampleCountFlagBits;
	var loadOp:VkAttachmentLoadOp;
	var storeOp:VkAttachmentStoreOp;
	var stencilLoadOp:VkAttachmentLoadOp;
	var stencilStoreOp:VkAttachmentStoreOp;
	var initialLayout:VkImageLayout;
	var finalLayout:VkImageLayout;
}

@:include("vulkan/vulkan_core.h")
@:native("VkAttachmentReference2")
extern class VkAttachmentReference2 {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var attachment:UInt32;
	var layout:VkImageLayout;
	var aspectMask:VkImageAspectFlags;
}

@:include("vulkan/vulkan_core.h")
@:native("VkSubpassDescription2")
extern class VkSubpassDescription2 {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var flags:VkSubpassDescriptionFlags;
	var pipelineBindPoint:VkPipelineBindPoint;
	var viewMask:UInt32;
	var inputAttachmentCount:UInt32;
	var pInputAttachments:RawConstPointer<VkAttachmentReference2>;
	var colorAttachmentCount:UInt32;
	var pColorAttachments:RawConstPointer<VkAttachmentReference2>;
	var pResolveAttachments:RawConstPointer<VkAttachmentReference2>;
	var pDepthStencilAttachment:RawConstPointer<VkAttachmentReference2>;
	var preserveAttachmentCount:UInt32;
	var pPreserveAttachments:RawConstPointer<UInt32>;
}

@:include("vulkan/vulkan_core.h")
@:native("VkSubpassDependency2")
extern class VkSubpassDependency2 {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var srcSubpass:UInt32;
	var dstSubpass:UInt32;
	var srcStageMask:VkPipelineStageFlags;
	var dstStageMask:VkPipelineStageFlags;
	var srcAccessMask:VkAccessFlags;
	var dstAccessMask:VkAccessFlags;
	var dependencyFlags:VkDependencyFlags;
	var viewOffset:Int;
}

@:include("vulkan/vulkan_core.h")
@:native("VkSubpassBeginInfo")
extern class VkSubpassBeginInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var contents:VkSubpassContents;
}

@:include("vulkan/vulkan_core.h")
@:native("VkSubpassEndInfo")
extern class VkSubpassEndInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
}

@:include("vulkan/vulkan_core.h")
@:native("VkRenderPassCreateInfo2")
extern class VkRenderPassCreateInfo2 {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var flags:VkRenderPassCreateFlags;
	var attachmentCount:UInt32;
	var pAttachments:RawConstPointer<VkAttachmentDescription2>;
	var subpassCount:UInt32;
	var pSubpasses:RawConstPointer<VkSubpassDescription2>;
	var dependencyCount:UInt32;
	var pDependencies:RawConstPointer<VkSubpassDependency2>;
	var correlatedViewMaskCount:UInt32;
	var pCorrelatedViewMasks:RawConstPointer<UInt32>;
}

@:include("vulkan/vulkan_core.h")
@:native("VkSubpassDescriptionDepthStencilResolve")
extern class VkSubpassDescriptionDepthStencilResolve {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var depthResolveMode:VkResolveModeFlagBits;
	var stencilResolveMode:VkResolveModeFlagBits;
	var pDepthStencilResolveAttachment:RawConstPointer<VkAttachmentReference2>;
}

@:include("vulkan/vulkan_core.h")
@:native("VkPhysicalDeviceDepthStencilResolveProperties")
extern class VkPhysicalDeviceDepthStencilResolveProperties {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawPointer<cpp.Void>;
	var supportedDepthResolveModes:VkResolveModeFlags;
	var supportedStencilResolveModes:VkResolveModeFlags;
	var independentResolveNone:VkBool32;
	var independentResolve:VkBool32;
}

@:include("vulkan/vulkan_core.h")
@:native("VkImageStencilUsageCreateInfo")
extern class VkImageStencilUsageCreateInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var stencilUsage:VkImageUsageFlags;
}

@:include("vulkan/vulkan_core.h")
@:native("VkPhysicalDeviceImagelessFramebufferFeatures")
extern class VkPhysicalDeviceImagelessFramebufferFeatures {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawPointer<cpp.Void>;
	var imagelessFramebuffer:VkBool32;
}

@:include("vulkan/vulkan_core.h")
@:native("VkFramebufferAttachmentImageInfo")
extern class VkFramebufferAttachmentImageInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var flags:VkImageCreateFlags;
	var usage:VkImageUsageFlags;
	var width:UInt32;
	var height:UInt32;
	var layerCount:UInt32;
	var viewFormatCount:UInt32;
	var pViewFormats:RawConstPointer<VkFormat>;
}

@:include("vulkan/vulkan_core.h")
@:native("VkRenderPassAttachmentBeginInfo")
extern class VkRenderPassAttachmentBeginInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var attachmentCount:UInt32;
	var pAttachments:RawConstPointer<VkImageView>;
}

@:include("vulkan/vulkan_core.h")
@:native("VkFramebufferAttachmentsCreateInfo")
extern class VkFramebufferAttachmentsCreateInfo {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var attachmentImageInfoCount:UInt32;
	var pAttachmentImageInfos:RawConstPointer<VkFramebufferAttachmentImageInfo>;
}

@:include("vulkan/vulkan_core.h")
@:native("VkPhysicalDeviceSeparateDepthStencilLayoutsFeatures")
extern class VkPhysicalDeviceSeparateDepthStencilLayoutsFeatures {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawPointer<cpp.Void>;
	var separateDepthStencilLayouts:VkBool32;
}

@:include("vulkan/vulkan_core.h")
@:native("VkAttachmentReferenceStencilLayout")
extern class VkAttachmentReferenceStencilLayout {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawPointer<cpp.Void>;
	var stencilLayout:VkImageLayout;
}

@:include("vulkan/vulkan_core.h")
@:native("VkAttachmentDescriptionStencilLayout")
extern class VkAttachmentDescriptionStencilLayout {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawPointer<cpp.Void>;
	var stencilInitialLayout:VkImageLayout;
	var stencilFinalLayout:VkImageLayout;
}

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkResetQueryPool")
typedef PFN_vkResetQueryPool = Callable<(device:VkDevice, queryPool:VkQueryPool, firstQuery:UInt32, queryCount:RawPointer<UInt32>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkGetSemaphoreCounterValue")
typedef PFN_vkGetSemaphoreCounterValue = Callable<(device:VkDevice, semaphore:VkSemaphore, pValue:RawPointer<UInt64>) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkWaitSemaphores")
typedef PFN_vkWaitSemaphores = Callable<(device:VkDevice, pWaitInfo:RawConstPointer<VkSemaphoreWaitInfo>, timeout:RawPointer<UInt64>) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkSignalSemaphore")
typedef PFN_vkSignalSemaphore = Callable<(device:VkDevice, pSignalInfo:RawConstPointer<VkSemaphoreSignalInfo>) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkGetBufferDeviceAddress")
typedef PFN_vkGetBufferDeviceAddress = Callable<(device:VkDevice, pInfo:RawConstPointer<VkBufferDeviceAddressInfo>) -> VkDeviceAddress>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkGetBufferOpaqueCaptureAddress")
typedef PFN_vkGetBufferOpaqueCaptureAddress = Callable<(device:VkDevice, pInfo:RawConstPointer<VkBufferDeviceAddressInfo>) -> UInt64>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkGetDeviceMemoryOpaqueCaptureAddress")
typedef PFN_vkGetDeviceMemoryOpaqueCaptureAddress = Callable<(device:VkDevice, pInfo:RawConstPointer<VkDeviceMemoryOpaqueCaptureAddressInfo>) -> UInt64>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCmdDrawIndirectCount")
typedef PFN_vkCmdDrawIndirectCount = Callable<(commandBuffer:VkCommandBuffer, buffer:VkBuffer, offset:VkDeviceSize, countBuffer:VkBuffer,
		countBufferOffset:VkDeviceSize, maxDrawCount:UInt32, stride:RawPointer<UInt32>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCmdDrawIndexedIndirectCount")
typedef PFN_vkCmdDrawIndexedIndirectCount = Callable<(commandBuffer:VkCommandBuffer, buffer:VkBuffer, offset:VkDeviceSize, countBuffer:VkBuffer,
		countBufferOffset:VkDeviceSize, maxDrawCount:UInt32, stride:RawPointer<UInt32>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCreateRenderPass2")
typedef PFN_vkCreateRenderPass2 = Callable<(device:VkDevice, pCreateInfo:RawConstPointer<VkRenderPassCreateInfo2>,
		pAllocator:RawConstPointer<VkAllocationCallbacks>, pRenderPass:RawPointer<VkRenderPass>) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCmdBeginRenderPass2")
typedef PFN_vkCmdBeginRenderPass2 = Callable<(commandBuffer:VkCommandBuffer, pRenderPassBegin:RawConstPointer<VkRenderPassBeginInfo>,
		pSubpassBeginInfo:RawConstPointer<VkSubpassBeginInfo>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCmdNextSubpass2")
typedef PFN_vkCmdNextSubpass2 = Callable<(commandBuffer:VkCommandBuffer, pSubpassBeginInfo:RawConstPointer<VkSubpassBeginInfo>,
		pSubpassEndInfo:RawConstPointer<VkSubpassEndInfo>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCmdEndRenderPass2")
typedef PFN_vkCmdEndRenderPass2 = Callable<(commandBuffer:VkCommandBuffer, pSubpassEndInfo:RawConstPointer<VkSubpassEndInfo>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("VkSurfaceCapabilitiesKHR")
extern class VkSurfaceCapabilitiesKHR {
	@:haxe.warning("-WAll")
	public function new() {}
	var minImageCount:UInt32;
	var maxImageCount:UInt32;
	var currentExtent:VkExtent2D;
	var minImageExtent:VkExtent2D;
	var maxImageExtent:VkExtent2D;
	var maxImageArrayLayers:UInt32;
	var supportedTransforms:VkSurfaceTransformFlagsKHR;
	var currentTransform:VkSurfaceTransformFlagBitsKHR;
	var supportedCompositeAlpha:VkCompositeAlphaFlagsKHR;
	var supportedUsageFlags:VkImageUsageFlags;
}

@:include("vulkan/vulkan_core.h")
@:native("VkSurfaceFormatKHR")
extern class VkSurfaceFormatKHR {
	@:haxe.warning("-WAll")
	public function new() {}
	var format:VkFormat;
	var colorSpace:VkColorSpaceKHR;
}

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkDestroySurfaceKHR")
typedef PFN_vkDestroySurfaceKHR = Callable<(instance:VkInstance, surface:VkSurfaceKHR, pAllocator:RawConstPointer<VkAllocationCallbacks>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkGetPhysicalDeviceSurfaceSupportKHR")
typedef PFN_vkGetPhysicalDeviceSurfaceSupportKHR = Callable<(physicalDevice:VkPhysicalDevice, queueFamilyIndex:UInt32, surface:VkSurfaceKHR,
		pSupported:RawPointer<VkBool32>) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkGetPhysicalDeviceSurfaceCapabilitiesKHR")
typedef PFN_vkGetPhysicalDeviceSurfaceCapabilitiesKHR = Callable<(physicalDevice:VkPhysicalDevice, surface:VkSurfaceKHR,
		pSurfaceCapabilities:RawPointer<VkSurfaceCapabilitiesKHR>) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkGetPhysicalDeviceSurfaceFormatsKHR")
typedef PFN_vkGetPhysicalDeviceSurfaceFormatsKHR = Callable<(physicalDevice:VkPhysicalDevice, surface:VkSurfaceKHR, pSurfaceFormatCount:RawPointer<UInt32>,
		pSurfaceFormats:RawPointer<VkSurfaceFormatKHR>) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkGetPhysicalDeviceSurfacePresentModesKHR")
typedef PFN_vkGetPhysicalDeviceSurfacePresentModesKHR = Callable<(physicalDevice:VkPhysicalDevice, surface:VkSurfaceKHR, pPresentModeCount:RawPointer<UInt32>,
		pPresentModes:RawPointer<VkPresentModeKHR>) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("VkSwapchainCreateInfoKHR")
extern class VkSwapchainCreateInfoKHR {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var flags:VkSwapchainCreateFlagsKHR;
	var surface:VkSurfaceKHR;
	var minImageCount:UInt32;
	var imageFormat:VkFormat;
	var imageColorSpace:VkColorSpaceKHR;
	var imageExtent:VkExtent2D;
	var imageArrayLayers:UInt32;
	var imageUsage:VkImageUsageFlags;
	var imageSharingMode:VkSharingMode;
	var queueFamilyIndexCount:UInt32;
	var pQueueFamilyIndices:RawConstPointer<UInt32>;
	var preTransform:VkSurfaceTransformFlagBitsKHR;
	var compositeAlpha:VkCompositeAlphaFlagBitsKHR;
	var presentMode:VkPresentModeKHR;
	var clipped:VkBool32;
	var oldSwapchain:VkSwapchainKHR;
}

@:include("vulkan/vulkan_core.h")
@:native("VkPresentInfoKHR")
extern class VkPresentInfoKHR {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var waitSemaphoreCount:UInt32;
	var pWaitSemaphores:RawConstPointer<VkSemaphore>;
	var swapchainCount:UInt32;
	var pSwapchains:RawConstPointer<VkSwapchainKHR>;
	var pImageIndices:RawConstPointer<UInt32>;
	var pResults:RawPointer<VkResult>;
}

@:include("vulkan/vulkan_core.h")
@:native("VkImageSwapchainCreateInfoKHR")
extern class VkImageSwapchainCreateInfoKHR {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var swapchain:VkSwapchainKHR;
}

@:include("vulkan/vulkan_core.h")
@:native("VkBindImageMemorySwapchainInfoKHR")
extern class VkBindImageMemorySwapchainInfoKHR {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var swapchain:VkSwapchainKHR;
	var imageIndex:UInt32;
}

@:include("vulkan/vulkan_core.h")
@:native("VkAcquireNextImageInfoKHR")
extern class VkAcquireNextImageInfoKHR {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var swapchain:VkSwapchainKHR;
	var timeout:UInt64;
	var semaphore:VkSemaphore;
	var fence:VkFence;
	var deviceMask:UInt32;
}

@:include("vulkan/vulkan_core.h")
@:native("VkDeviceGroupPresentCapabilitiesKHR")
extern class VkDeviceGroupPresentCapabilitiesKHR {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawPointer<cpp.Void>;

	/**
	 * length 32
	* **/
	var presentMask:RawPointer<UInt32>;

	var modes:VkDeviceGroupPresentModeFlagsKHR;
}

@:include("vulkan/vulkan_core.h")
@:native("VkDeviceGroupPresentInfoKHR")
extern class VkDeviceGroupPresentInfoKHR {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var swapchainCount:UInt32;
	var pDeviceMasks:RawConstPointer<UInt32>;
	var mode:VkDeviceGroupPresentModeFlagBitsKHR;
}

@:include("vulkan/vulkan_core.h")
@:native("VkDeviceGroupSwapchainCreateInfoKHR")
extern class VkDeviceGroupSwapchainCreateInfoKHR {
	@:haxe.warning("-WAll")
	public function new() {}
	var sType:VkStructureType;
	var pNext:RawConstPointer<cpp.Void>;
	var modes:VkDeviceGroupPresentModeFlagsKHR;
}

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkCreateSwapchainKHR")
typedef PFN_vkCreateSwapchainKHR = Callable<(device:VkDevice, pCreateInfo:RawConstPointer<VkSwapchainCreateInfoKHR>,
		pAllocator:RawConstPointer<VkAllocationCallbacks>, pSwapchain:RawPointer<VkSwapchainKHR>) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkDestroySwapchainKHR")
typedef PFN_vkDestroySwapchainKHR = Callable<(device:VkDevice, swapchain:VkSwapchainKHR, pAllocator:RawConstPointer<VkAllocationCallbacks>) -> Void>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkGetSwapchainImagesKHR")
typedef PFN_vkGetSwapchainImagesKHR = Callable<(device:VkDevice, swapchain:VkSwapchainKHR, pSwapchainImageCount:RawPointer<UInt32>,
		pSwapchainImages:RawPointer<VkImage>) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkAcquireNextImageKHR")
typedef PFN_vkAcquireNextImageKHR = Callable<(device:VkDevice, swapchain:VkSwapchainKHR, timeout:UInt64, semaphore:VkSemaphore, fence:VkFence,
		pImageIndex:RawPointer<UInt32>) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkQueuePresentKHR")
typedef PFN_vkQueuePresentKHR = Callable<(queue:VkQueue, pPresentInfo:RawConstPointer<VkPresentInfoKHR>) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkGetDeviceGroupPresentCapabilitiesKHR")
typedef PFN_vkGetDeviceGroupPresentCapabilitiesKHR = Callable<(device:VkDevice,
		pDeviceGroupPresentCapabilities:RawPointer<VkDeviceGroupPresentCapabilitiesKHR>) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkGetDeviceGroupSurfacePresentModesKHR")
typedef PFN_vkGetDeviceGroupSurfacePresentModesKHR = Callable<(device:VkDevice, surface:VkSurfaceKHR,
		pModes:RawPointer<VkDeviceGroupPresentModeFlagsKHR>) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkGetPhysicalDevicePresentRectanglesKHR")
typedef PFN_vkGetPhysicalDevicePresentRectanglesKHR = Callable<(physicalDevice:VkPhysicalDevice, surface:VkSurfaceKHR, pRectCount:RawPointer<UInt32>,
		pRects:RawPointer<VkRect2D>) -> VkResult>;

@:include("vulkan/vulkan_core.h")
@:native("PFN_vkAcquireNextImage2KHR")
typedef PFN_vkAcquireNextImage2KHR = Callable<(device:VkDevice, pAcquireInfo:RawConstPointer<VkAcquireNextImageInfoKHR>,
		pImageIndex:RawPointer<UInt32>) -> VkResult>;
