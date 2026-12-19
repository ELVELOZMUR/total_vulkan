package vulkan;

import cpp.RawConstPointer;
import cpp.RawPointer;
import cpp.ConstCharStar;
import cpp.SizeT;
import cpp.UInt32;
import cpp.UInt64;
import vulkan.VkStructs;
import vulkan.VkEnums;
import vulkan.VkTypes;
import vulkan.VkFlagbits;

// main use of Vulkan
@:keep
@:buildXml("<include name='${haxelib:total_vulkan}/Build.xml' />")
@:include("vulkan/vulkan_core.h")
extern class VkFuncs {
	/**
	 * Use this function to set the api version. Shorthand for `untyped __cpp__("VK_API_VERSION_1_0")`
	 */
	public static inline function version10():Dynamic {
		return untyped __cpp__("VK_API_VERSION_1_0");
	}

	/**
	 * Use this function to set the api version. Shorthand for `untyped __cpp__("VK_API_VERSION_1_1")`
	 */
	public static inline function version11():Dynamic {
		return untyped __cpp__("VK_API_VERSION_1_1");
	}

	/**
	 * Use this function to set the api version. Shorthand for `untyped __cpp__("VK_API_VERSION_1_2")`
	 */
	public static inline function version12():Dynamic {
		return untyped __cpp__("VK_API_VERSION_1_2");
	}

	/**
	 * Use this function to set the api version. Shorthand for `untyped __cpp__("VK_API_VERSION_1_3")`
	 */
	public static inline function version13():Dynamic {
		return untyped __cpp__("VK_API_VERSION_1_3");
	}

	/**
	 * Use this function to set the api version. Shorthand for `untyped __cpp__("VK_API_VERSION_1_4")`
	 */
	public static inline function version14():Dynamic {
		return untyped __cpp__("VK_API_VERSION_1_4");
	}

	/**
	 * Use this function to define null handles. Shorthand for `untyped __cpp__("VK_NULL_HANDLE")` 
	 */
	public static inline function null_handle():Dynamic {
		return untyped __cpp__("VK_NULL_HANDLE");
	}

	@:native("vkCreateInstance")
	public static extern function vkCreateInstance(pCreateInfo:RawConstPointer<VkInstanceCreateInfo>, pAllocator:RawConstPointer<VkAllocationCallbacks>,
		pInstance:RawPointer<VkInstance>):VkResult;

	@:native("vkDestroyInstance")
	public static extern function vkDestroyInstance(instance:VkInstance, pAllocator:RawConstPointer<VkAllocationCallbacks>):Void;

	@:native("vkEnumeratePhysicalDevices")
	public static extern function vkEnumeratePhysicalDevices(instance:VkInstance, pPhysicalDeviceCount:RawPointer<UInt32>,
		pPhysicalDevices:RawPointer<VkPhysicalDevice>):VkResult;

	@:native("vkGetPhysicalDeviceFeatures")
	public static extern function vkGetPhysicalDeviceFeatures(physicalDevice:VkPhysicalDevice, pFeatures:RawPointer<VkPhysicalDeviceFeatures>):Void;

	@:native("vkGetPhysicalDeviceFormatProperties")
	public static extern function vkGetPhysicalDeviceFormatProperties(physicalDevice:VkPhysicalDevice, format:VkFormat,
		pFormatProperties:RawPointer<VkFormatProperties>):Void;

	@:native("vkGetPhysicalDeviceImageFormatProperties")
	public static extern function vkGetPhysicalDeviceImageFormatProperties(physicalDevice:VkPhysicalDevice, format:VkFormat, type:VkImageType,
		tiling:VkImageTiling, usage:VkImageUsageFlags, flags:VkImageCreateFlags, pImageFormatProperties:RawPointer<VkImageFormatProperties>):VkResult;

	@:native("vkGetPhysicalDeviceProperties")
	public static extern function vkGetPhysicalDeviceProperties(physicalDevice:VkPhysicalDevice, pProperties:RawPointer<VkPhysicalDeviceProperties>):Void;

	@:native("vkGetPhysicalDeviceQueueFamilyProperties")
	public static extern function vkGetPhysicalDeviceQueueFamilyProperties(physicalDevice:VkPhysicalDevice, pQueueFamilyPropertyCount:RawPointer<UInt32>,
		pQueueFamilyProperties:RawPointer<VkQueueFamilyProperties>):Void;

	@:native("vkGetPhysicalDeviceMemoryProperties")
	public static extern function vkGetPhysicalDeviceMemoryProperties(physicalDevice:VkPhysicalDevice,
		pMemoryProperties:RawPointer<VkPhysicalDeviceMemoryProperties>):Void;

	@:native("vkGetInstanceProcAddr")
	public static extern function vkGetInstanceProcAddr(instance:VkInstance, pName:ConstCharStar):PFN_vkVoidFunction;

	@:native("vkGetDeviceProcAddr")
	public static extern function vkGetDeviceProcAddr(device:VkDevice, pName:ConstCharStar):PFN_vkVoidFunction;

	@:native("vkCreateDevice")
	public static extern function vkCreateDevice(physicalDevice:VkPhysicalDevice, pCreateInfo:RawConstPointer<VkDeviceCreateInfo>,
		pAllocator:RawConstPointer<VkAllocationCallbacks>, pDevice:RawPointer<VkDevice>):VkResult;

	@:native("vkDestroyDevice")
	public static extern function vkDestroyDevice(device:VkDevice, pAllocator:RawConstPointer<VkAllocationCallbacks>):Void;

	@:native("vkEnumerateInstanceExtensionProperties")
	public static extern function vkEnumerateInstanceExtensionProperties(pLayerName:ConstCharStar, pPropertyCount:RawPointer<UInt32>,
		pProperties:RawPointer<VkExtensionProperties>):VkResult;

	@:native("vkEnumerateDeviceExtensionProperties")
	public static extern function vkEnumerateDeviceExtensionProperties(physicalDevice:VkPhysicalDevice, pLayerName:ConstCharStar,
		pPropertyCount:RawPointer<UInt32>, pProperties:RawPointer<VkExtensionProperties>):VkResult;

	@:native("vkEnumerateInstanceLayerProperties")
	public static extern function vkEnumerateInstanceLayerProperties(pPropertyCount:RawPointer<UInt32>, pProperties:RawPointer<VkLayerProperties>):VkResult;

	@:native("vkEnumerateDeviceLayerProperties")
	public static extern function vkEnumerateDeviceLayerProperties(physicalDevice:VkPhysicalDevice, pPropertyCount:RawPointer<UInt32>,
		pProperties:RawPointer<VkLayerProperties>):VkResult;

	@:native("vkGetDeviceQueue")
	public static extern function vkGetDeviceQueue(device:VkDevice, queueFamilyIndex:UInt32, queueIndex:UInt32, pQueue:RawPointer<VkQueue>):Void;

	@:native("vkQueueSubmit")
	public static extern function vkQueueSubmit(queue:VkQueue, submitCount:UInt32, pSubmits:RawConstPointer<VkSubmitInfo>, fence:VkFence):VkResult;

	@:native("vkQueueWaitIdle")
	public static extern function vkQueueWaitIdle(queue:VkQueue):VkResult;

	@:native("vkDeviceWaitIdle")
	public static extern function vkDeviceWaitIdle(device:VkDevice):VkResult;

	@:native("vkAllocateMemory")
	public static extern function vkAllocateMemory(device:VkDevice, pAllocateInfo:RawConstPointer<VkMemoryAllocateInfo>,
		pAllocator:RawConstPointer<VkAllocationCallbacks>, pMemory:RawPointer<VkDeviceMemory>):VkResult;

	@:native("vkFreeMemory")
	public static extern function vkFreeMemory(device:VkDevice, memory:VkDeviceMemory, pAllocator:RawConstPointer<VkAllocationCallbacks>):Void;

	@:native("vkMapMemory")
	public static extern function vkMapMemory(device:VkDevice, memory:VkDeviceMemory, offset:VkDeviceSize, size:VkDeviceSize, flags:VkMemoryMapFlags,
		ppData:RawPointer<RawPointer<cpp.Void>>):VkResult;

	@:native("vkUnmapMemory")
	public static extern function vkUnmapMemory(device:VkDevice, memory:VkDeviceMemory):Void;

	@:native("vkFlushMappedMemoryRanges")
	public static extern function vkFlushMappedMemoryRanges(device:VkDevice, memoryRangeCount:UInt32,
		pMemoryRanges:RawConstPointer<VkMappedMemoryRange>):VkResult;

	@:native("vkInvalidateMappedMemoryRanges")
	public static extern function vkInvalidateMappedMemoryRanges(device:VkDevice, memoryRangeCount:UInt32,
		pMemoryRanges:RawConstPointer<VkMappedMemoryRange>):VkResult;

	@:native("vkGetDeviceMemoryCommitment")
	public static extern function vkGetDeviceMemoryCommitment(device:VkDevice, memory:VkDeviceMemory, pCommittedMemoryInBytes:RawPointer<VkDeviceSize>):Void;

	@:native("vkBindBufferMemory")
	public static extern function vkBindBufferMemory(device:VkDevice, buffer:VkBuffer, memory:VkDeviceMemory, memoryOffset:VkDeviceSize):VkResult;

	@:native("vkBindImageMemory")
	public static extern function vkBindImageMemory(device:VkDevice, image:VkImage, memory:VkDeviceMemory, memoryOffset:VkDeviceSize):VkResult;

	@:native("vkGetBufferMemoryRequirements")
	public static extern function vkGetBufferMemoryRequirements(device:VkDevice, buffer:VkBuffer, pMemoryRequirements:RawPointer<VkMemoryRequirements>):Void;

	@:native("vkGetImageMemoryRequirements")
	public static extern function vkGetImageMemoryRequirements(device:VkDevice, image:VkImage, pMemoryRequirements:RawPointer<VkMemoryRequirements>):Void;

	@:native("vkGetImageSparseMemoryRequirements")
	public static extern function vkGetImageSparseMemoryRequirements(device:VkDevice, image:VkImage, pSparseMemoryRequirementCount:RawPointer<UInt32>,
		pSparseMemoryRequirements:RawPointer<VkSparseImageMemoryRequirements>):Void;

	@:native("vkGetPhysicalDeviceSparseImageFormatProperties")
	public static extern function vkGetPhysicalDeviceSparseImageFormatProperties(physicalDevice:VkPhysicalDevice, format:VkFormat, type:VkImageType,
		samples:VkSampleCountFlagBits, usage:VkImageUsageFlags, tiling:VkImageTiling, pPropertyCount:RawPointer<UInt32>,
		pProperties:RawPointer<VkSparseImageFormatProperties>):Void;

	@:native("vkQueueBindSparse")
	public static extern function vkQueueBindSparse(queue:VkQueue, bindInfoCount:UInt32, pBindInfo:RawConstPointer<VkBindSparseInfo>, fence:VkFence):VkResult;

	@:native("vkCreateFence")
	public static extern function vkCreateFence(device:VkDevice, pCreateInfo:RawConstPointer<VkFenceCreateInfo>,
		pAllocator:RawConstPointer<VkAllocationCallbacks>, pFence:RawPointer<VkFence>):VkResult;

	@:native("vkDestroyFence")
	public static extern function vkDestroyFence(device:VkDevice, fence:VkFence, pAllocator:RawConstPointer<VkAllocationCallbacks>):Void;

	@:native("vkResetFences")
	public static extern function vkResetFences(device:VkDevice, fenceCount:UInt32, pFences:RawConstPointer<VkFence>):VkResult;

	@:native("vkGetFenceStatus")
	public static extern function vkGetFenceStatus(device:VkDevice, fence:VkFence):VkResult;

	@:native("vkWaitForFences")
	public static extern function vkWaitForFences(device:VkDevice, fenceCount:UInt32, pFences:RawConstPointer<VkFence>, waitAll:VkBool32,
		timeout:UInt64):VkResult;

	@:native("vkCreateSemaphore")
	public static extern function vkCreateSemaphore(device:VkDevice, pCreateInfo:RawConstPointer<VkSemaphoreCreateInfo>,
		pAllocator:RawConstPointer<VkAllocationCallbacks>, pSemaphore:RawPointer<VkSemaphore>):VkResult;

	@:native("vkDestroySemaphore")
	public static extern function vkDestroySemaphore(device:VkDevice, semaphore:VkSemaphore, pAllocator:RawConstPointer<VkAllocationCallbacks>):Void;

	@:native("vkCreateQueryPool")
	public static extern function vkCreateQueryPool(device:VkDevice, pCreateInfo:RawConstPointer<VkQueryPoolCreateInfo>,
		pAllocator:RawConstPointer<VkAllocationCallbacks>, pQueryPool:RawPointer<VkQueryPool>):VkResult;

	@:native("vkDestroyQueryPool")
	public static extern function vkDestroyQueryPool(device:VkDevice, queryPool:VkQueryPool, pAllocator:RawConstPointer<VkAllocationCallbacks>):Void;

	@:native("vkGetQueryPoolResults")
	public static extern function vkGetQueryPoolResults(device:VkDevice, queryPool:VkQueryPool, firstQuery:UInt32, queryCount:UInt32, dataSize:SizeT,
		pData:RawPointer<cpp.Void>, stride:VkDeviceSize, flags:VkQueryResultFlags):VkResult;

	@:native("vkCreateBuffer")
	public static extern function vkCreateBuffer(device:VkDevice, pCreateInfo:RawConstPointer<VkBufferCreateInfo>,
		pAllocator:RawConstPointer<VkAllocationCallbacks>, pBuffer:RawPointer<VkBuffer>):VkResult;

	@:native("vkDestroyBuffer")
	public static extern function vkDestroyBuffer(device:VkDevice, buffer:VkBuffer, pAllocator:RawConstPointer<VkAllocationCallbacks>):Void;

	@:native("vkCreateImage")
	public static extern function vkCreateImage(device:VkDevice, pCreateInfo:RawConstPointer<VkImageCreateInfo>,
		pAllocator:RawConstPointer<VkAllocationCallbacks>, pImage:RawPointer<VkImage>):VkResult;

	@:native("vkDestroyImage")
	public static extern function vkDestroyImage(device:VkDevice, image:VkImage, pAllocator:RawConstPointer<VkAllocationCallbacks>):Void;

	@:native("vkGetImageSubresourceLayout")
	public static extern function vkGetImageSubresourceLayout(device:VkDevice, image:VkImage, pSubresource:RawConstPointer<VkImageSubresource>,
		pLayout:RawPointer<VkSubresourceLayout>):Void;

	@:native("vkCreateImageView")
	public static extern function vkCreateImageView(device:VkDevice, pCreateInfo:RawConstPointer<VkImageViewCreateInfo>,
		pAllocator:RawConstPointer<VkAllocationCallbacks>, pView:RawPointer<VkImageView>):VkResult;

	@:native("vkDestroyImageView")
	public static extern function vkDestroyImageView(device:VkDevice, imageViewVkImageView:VkImageView, pAllocator:RawConstPointer<VkAllocationCallbacks>):Void;

	@:native("vkCreateCommandPool")
	public static extern function vkCreateCommandPool(device:VkDevice, pAllocator:RawConstPointer<VkAllocationCallbacks>,
		pCommandPool:RawPointer<VkCommandPool>):VkResult;

	@:native("vkDestroyCommandPool")
	public static extern function vkDestroyCommandPool(device:VkDevice, commandPool:VkCommandPool, pAllocator:RawConstPointer<VkAllocationCallbacks>):Void;

	@:native("vkResetCommandPool")
	public static extern function vkResetCommandPool(device:VkDevice, commandPool:VkCommandPool, flags:VkCommandPoolResetFlags):VkResult;

	@:native("vkAllocateCommandBuffers")
	public static extern function vkAllocateCommandBuffers(device:VkDevice, pAllocateInfo:RawConstPointer<VkCommandBufferAllocateInfo>,
		pCommandBuffers:RawPointer<VkCommandBuffer>):VkResult;

	@:native("vkFreeCommandBuffers")
	public static extern function vkFreeCommandBuffers(device:VkDevice, commandPool:VkCommandPool, commandBufferCount:UInt32,
		pCommandBuffers:RawConstPointer<VkCommandBuffer>):Void;

	@:native("vkBeginCommandBuffer")
	public static extern function vkBeginCommandBuffer(commandBuffer:VkCommandBuffer, pBeginInfo:RawConstPointer<VkCommandBufferBeginInfo>):VkResult;

	@:native("vkEndCommandBuffer")
	public static extern function vkEndCommandBuffer(commandBuffer:VkCommandBuffer):VkResult;

	@:native("vkResetCommandBuffer")
	public static extern function vkResetCommandBuffer(commandBuffer:VkCommandBuffer, flags:VkCommandBufferResetFlags):VkResult;

	@:native("vkCmdCopyBuffer")
	public static extern function vkCmdCopyBuffer(commandBuffer:VkCommandBuffer, srcBuffer:VkBuffer, dstBuffer:VkBuffer, regionCount:UInt32,
		pRegions:RawConstPointer<VkBufferCopy>):Void;

	@:native("vkCmdCopyImage")
	public static extern function vkCmdCopyImage(commandBuffer:VkCommandBuffer, srcImage:VkImage, srcImageLayout:VkImageLayout, dstImage:VkImage,
		dstImageLayout:VkImageLayout, regionCount:UInt32, pRegions:RawConstPointer<VkImageCopy>):Void;

	@:native("vkCmdCopyBufferToImage")
	public static extern function vkCmdCopyBufferToImage(commandBuffer:VkCommandBuffer, srcBuffer:VkBuffer, dstImage:VkImage, dstImageLayout:VkImageLayout,
		regionCount:UInt32, pRegions:RawConstPointer<VkBufferImageCopy>):Void;

	@:native("vkCmdCopyImageToBuffer")
	public static extern function vkCmdCopyImageToBuffer(commandBuffer:VkCommandBuffer, srcImage:VkImage, srcImageLayout:VkImageLayout, dstBuffer:VkBuffer,
		regionCount:UInt32, pRegions:RawConstPointer<VkBufferImageCopy>):Void;

	@:native("vkCmdUpdateBuffer")
	public static extern function vkCmdUpdateBuffer(commandBuffer:VkCommandBuffer, dstBuffer:VkBuffer, dstOffset:VkDeviceSize, dataSize:VkDeviceSize,
		pData:RawConstPointer<cpp.Void>):Void;

	@:native("vkCmdFillBuffer")
	public static extern function vkCmdFillBuffer(commandBuffer:VkCommandBuffer, dstBuffer:VkBuffer, dstOffset:VkDeviceSize, size:VkDeviceSize,
		data:UInt32):Void;

	@:native("vkCmdPipelineBarrier")
	public static extern function vkCmdPipelineBarrier(commandBuffer:VkCommandBuffer, srcStageMask:VkPipelineStageFlags, dstStageMask:VkPipelineStageFlags,
		dependencyFlags:VkDependencyFlags, memoryBarrierCount:UInt32, pMemoryBarriers:RawConstPointer<VkMemoryBarrier>, bufferMemoryBarrierCount:UInt32,
		pBufferMemoryBarriers:RawConstPointer<VkBufferMemoryBarrier>, imageMemoryBarrierCount:UInt32,
		pImageMemoryBarriers:RawConstPointer<VkImageMemoryBarrier>):Void;

	@:native("vkCmdBeginQuery")
	public static extern function vkCmdBeginQuery(commandBuffer:VkCommandBuffer, queryPool:VkQueryPool, query:UInt32, flags:VkQueryControlFlags):Void;

	@:native("vkCmdEndQuery")
	public static extern function vkCmdEndQuery(commandBuffer:VkCommandBuffer, queryPool:VkQueryPool, query:UInt32):Void;

	@:native("vkCmdResetQueryPool")
	public static extern function vkCmdResetQueryPool(commandBuffer:VkCommandBuffer, queryPool:VkQueryPool, firstQuery:UInt32, queryCount:UInt32):Void;

	@:native("vkCmdWriteTimestamp")
	public static extern function vkCmdWriteTimestamp(commandBuffer:VkCommandBuffer, pipelineStage:VkPipelineStageFlagBits, queryPool:VkQueryPool,
		query:UInt32):Void;

	@:native("vkCmdCopyQueryPoolResults")
	public static extern function vkCmdCopyQueryPoolResults(commandBuffer:VkCommandBuffer, queryPool:VkQueryPool, firstQuery:UInt32, queryCount:UInt32,
		dstBuffer:VkBuffer, dstOffset:VkDeviceSize, stride:VkDeviceSize, flags:VkQueryResultFlags):Void;

	@:native("vkCmdExecuteCommands")
	public static extern function vkCmdExecuteCommands(commandBuffer:VkCommandBuffer, commandBufferCount:UInt32,
		pCommandBuffers:RawConstPointer<VkCommandBuffer>):Void;

	@:native("vkCreateEvent")
	public static extern function vkCreateEvent(device:VkDevice, pCreateInfo:RawConstPointer<VkEventCreateInfo>,
		pAllocator:RawConstPointer<VkAllocationCallbacks>, pEvent:RawPointer<VkEvent>):VkResult;

	@:native("vkDestroyEvent")
	public static extern function vkDestroyEvent(device:VkDevice, event:VkEvent, pAllocator:RawConstPointer<VkAllocationCallbacks>):Void;

	@:native("vkGetEventStatus")
	public static extern function vkGetEventStatus(device:VkDevice, event:VkEvent):VkResult;

	@:native("vkSetEvent")
	public static extern function vkSetEvent(device:VkDevice, event:VkEvent):VkResult;

	@:native("vkResetEvent")
	public static extern function vkResetEvent(device:VkDevice, event:VkEvent):VkResult;

	@:native("vkCreateBufferView")
	public static extern function vkCreateBufferView(device:VkDevice, pCreateInfo:RawConstPointer<VkBufferViewCreateInfo>,
		pAllocator:RawConstPointer<VkAllocationCallbacks>, pView:RawPointer<VkBufferView>):VkResult;

	@:native("vkDestroyBufferView")
	public static extern function vkDestroyBufferView(device:VkDevice, bufferView:VkBufferView, pAllocator:RawConstPointer<VkAllocationCallbacks>):Void;

	@:native("vkCreateShaderModule")
	public static extern function vkCreateShaderModule(device:VkDevice, pCreateInfo:RawConstPointer<VkShaderModuleCreateInfo>,
		pAllocator:RawConstPointer<VkAllocationCallbacks>, pShaderModule:RawPointer<VkShaderModule>):VkResult;

	@:native("vkDestroyShaderModule")
	public static extern function vkDestroyShaderModule(device:VkDevice, shaderModule:VkShaderModule, pAllocator:RawConstPointer<VkAllocationCallbacks>):Void;

	@:native("vkCreatePipelineCache")
	public static extern function vkCreatePipelineCache(device:VkDevice, pCreateInfo:RawConstPointer<VkPipelineCacheCreateInfo>,
		pAllocator:RawConstPointer<VkAllocationCallbacks>, pPipelineCache:RawPointer<VkPipelineCache>):VkResult;

	@:native("vkDestroyPipelineCache")
	public static extern function vkDestroyPipelineCache(device:VkDevice, pipelineCache:VkPipelineCache,
		pAllocator:RawConstPointer<VkAllocationCallbacks>):Void;

	@:native("vkGetPipelineCacheData")
	public static extern function vkGetPipelineCacheData(device:VkDevice, pipelineCache:VkPipelineCache, pDataSize:RawPointer<SizeT>,
		pData:RawPointer<Void>):VkResult;

	@:native("vkMergePipelineCaches")
	public static extern function vkMergePipelineCaches(device:VkDevice, dstCache:VkPipelineCache, srcCacheCount:UInt32,
		pSrcCaches:RawConstPointer<VkPipelineCache>):VkResult;

	@:native("vkCreateComputePipelines")
	public static extern function vkCreateComputePipelines(device:VkDevice, pipelineCache:VkPipelineCache, createInfoCount:UInt32,
		pCreateInfos:RawConstPointer<VkComputePipelineCreateInfo>, pAllocator:RawConstPointer<VkAllocationCallbacks>,
		pPipelines:RawPointer<VkPipeline>):VkResult;

	@:native("vkDestroyPipeline")
	public static extern function vkDestroyPipeline(device:VkDevice, pipeline:VkPipeline, pAllocator:RawConstPointer<VkAllocationCallbacks>):Void;

	@:native("vkCreatePipelineLayout")
	public static extern function vkCreatePipelineLayout(device:VkDevice, pCreateInfo:RawConstPointer<VkPipelineLayoutCreateInfo>,
		pAllocator:RawConstPointer<VkAllocationCallbacks>, pPipelineLayout:RawPointer<VkPipelineLayout>):VkResult;

	@:native("vkDestroyPipelineLayout")
	public static extern function vkDestroyPipelineLayout(device:VkDevice, pipelineLayout:VkPipelineLayout,
		pAllocator:RawConstPointer<VkAllocationCallbacks>):Void;

	@:native("vkCreateSampler")
	public static extern function vkCreateSampler(device:VkDevice, pCreateInfo:RawConstPointer<VkSamplerCreateInfo>,
		pAllocator:RawConstPointer<VkAllocationCallbacks>, pSampler:RawPointer<VkSampler>):VkResult;

	@:native("vkDestroySampler")
	public static extern function vkDestroySampler(device:VkDevice, sampler:VkSampler, pAllocator:RawConstPointer<VkAllocationCallbacks>):Void;

	@:native("vkCreateDescriptorSetLayout")
	public static extern function vkCreateDescriptorSetLayout(device:VkDevice, pCreateInfo:RawConstPointer<VkDescriptorSetLayoutCreateInfo>,
		pAllocator:RawConstPointer<VkAllocationCallbacks>, pSetLayout:RawPointer<VkDescriptorSetLayout>):VkResult;

	@:native("vkDestroyDescriptorSetLayout")
	public static extern function vkDestroyDescriptorSetLayout(device:VkDevice, descriptorSetLayout:VkDescriptorSetLayout,
		pAllocator:RawConstPointer<VkAllocationCallbacks>):Void;

	@:native("vkCreateDescriptorPool")
	public static extern function vkCreateDescriptorPool(device:VkDevice, pCreateInfo:RawConstPointer<VkDescriptorPoolCreateInfo>,
		pAllocator:RawConstPointer<VkAllocationCallbacks>, pDescriptorPool:RawPointer<VkDescriptorPool>):VkResult;

	@:native("vkDestroyDescriptorPool")
	public static extern function vkDestroyDescriptorPool(device:VkDevice, descriptorPool:VkDescriptorPool,
		pAllocator:RawConstPointer<VkAllocationCallbacks>):Void;

	@:native("vkResetDescriptorPool")
	public static extern function vkResetDescriptorPool(device:VkDevice, descriptorPool:VkDescriptorPool, flags:VkDescriptorPoolResetFlags):VkResult;

	@:native("vkAllocateDescriptorSets")
	public static extern function vkAllocateDescriptorSets(device:VkDevice, pAllocateInfo:RawConstPointer<VkDescriptorSetAllocateInfo>,
		pDescriptorSets:RawPointer<VkDescriptorSet>):VkResult;

	@:native("vkFreeDescriptorSets")
	public static extern function vkFreeDescriptorSets(device:VkDevice, descriptorPool:VkDescriptorPool, descriptorSetCount:UInt32,
		pDescriptorSets:RawConstPointer<VkDescriptorSet>):VkResult;

	@:native("vkUpdateDescriptorSets")
	public static extern function vkUpdateDescriptorSets(device:VkDevice, descriptorWriteCount:UInt32,
		pDescriptorWrites:RawConstPointer<VkWriteDescriptorSet>, descriptorCopyCount:UInt32, pDescriptorCopies:RawConstPointer<VkCopyDescriptorSet>):Void;

	@:native("vkCmdBindPipeline")
	public static extern function vkCmdBindPipeline(commandBuffer:VkCommandBuffer, pipelineBindPoint:VkPipelineBindPoint, pipeline:VkPipeline):Void;

	@:native("vkCmdBindDescriptorSets")
	public static extern function vkCmdBindDescriptorSets(commandBuffer:VkCommandBuffer, pipelineBindPoint:VkPipelineBindPoint, layout:VkPipelineLayout,
		firstSet:UInt32, descriptorSetCount:UInt32, pDescriptorSets:RawConstPointer<VkDescriptorSet>, dynamicOffsetCount:UInt32,
		pDynamicOffsets:RawConstPointer<UInt32>):Void;

	@:native("vkCmdClearColorImage")
	public static extern function vkCmdClearColorImage(commandBuffer:VkCommandBuffer, image:VkImage, imageLayout:VkImageLayout,
		pColor:RawConstPointer<VkClearColorValue>, rangeCount:UInt32, pRanges:RawConstPointer<VkImageSubresourceRange>):Void;

	@:native("vkCmdDispatch")
	public static extern function vkCmdDispatch(commandBuffer:VkCommandBuffer, groupCountX:UInt32, groupCountY:UInt32, groupCountZ:UInt32):Void;

	@:native("vkCmdDispatchIndirect")
	public static extern function vkCmdDispatchIndirect(commandBuffer:VkCommandBuffer, buffer:VkBuffer, offset:VkDeviceSize):Void;

	@:native("vkCmdSetEvent")
	public static extern function vkCmdSetEvent(commandBuffer:VkCommandBuffer, event:VkEvent, stageMask:VkPipelineStageFlags):Void;

	@:native("vkCmdResetEvent")
	public static extern function vkCmdResetEvent(commandBuffer:VkCommandBuffer, event:VkEvent, stageMask:VkPipelineStageFlags):Void;

	@:native("vkCmdWaitEvents")
	public static extern function vkCmdWaitEvents(commandBuffer:VkCommandBuffer, eventCount:UInt32, pEvents:RawConstPointer<VkEvent>,
		srcStageMask:VkPipelineStageFlags, dstStageMask:VkPipelineStageFlags, memoryBarrierCount:UInt32, pMemoryBarriers:RawConstPointer<VkMemoryBarrier>,
		bufferMemoryBarrierCount:UInt32, pBufferMemoryBarriers:RawConstPointer<VkBufferMemoryBarrier>, imageMemoryBarrierCount:UInt32,
		pImageMemoryBarriers:RawConstPointer<VkImageMemoryBarrier>):Void;

	@:native("vkCmdPushConstants")
	public static extern function vkCmdPushConstants(commandBuffer:VkCommandBuffer, layout:VkPipelineLayout, stageFlags:VkShaderStageFlags, offset:UInt32,
		size:UInt32, pValues:RawConstPointer<Void>):Void;

	@:native("vkCreateGraphicsPipelines")
	public static extern function vkCreateGraphicsPipelines(device:VkDevice, pipelineCache:VkPipelineCache, createInfoCount:UInt32,
		pCreateInfos:RawConstPointer<VkGraphicsPipelineCreateInfo>, pAllocator:RawConstPointer<VkAllocationCallbacks>,
		pPipelines:RawPointer<VkPipeline>):VkResult;

	@:native("vkCreateFramebuffer")
	public static extern function vkCreateFramebuffer(device:VkDevice, pCreateInfo:RawConstPointer<VkFramebufferCreateInfo>,
		pAllocator:RawConstPointer<VkAllocationCallbacks>, pFramebuffer:RawPointer<VkFramebuffer>):VkResult;

	@:native("vkDestroyFramebuffer")
	public static extern function vkDestroyFramebuffer(device:VkDevice, framebuffer:VkFramebuffer, pAllocator:RawConstPointer<VkAllocationCallbacks>):Void;

	@:native("vkCreateRenderPass")
	public static extern function vkCreateRenderPass(device:VkDevice, pCreateInfo:RawConstPointer<VkRenderPassCreateInfo>,
		pAllocator:RawConstPointer<VkAllocationCallbacks>, pRenderPass:RawPointer<VkRenderPass>):VkResult;

	@:native("vkDestroyRenderPass")
	public static extern function vkDestroyRenderPass(device:VkDevice, renderPass:VkRenderPass, pAllocator:RawConstPointer<VkAllocationCallbacks>):Void;

	@:native("vkGetRenderAreaGranularity")
	public static extern function vkGetRenderAreaGranularity(device:VkDevice, renderPass:VkRenderPass, pGranularity:RawPointer<VkExtent2D>):Void;

	@:native("vkCmdSetViewport")
	public static extern function vkCmdSetViewport(commandBuffer:VkCommandBuffer, firstViewport:UInt32, viewportCount:UInt32,
		pViewports:RawConstPointer<VkViewport>):Void;

	@:native("vkCmdSetScissor")
	public static extern function vkCmdSetScissor(commandBuffer:VkCommandBuffer, firstScissor:UInt32, scissorCount:UInt32,
		pScissors:RawConstPointer<VkRect2D>):Void;

	@:native("vkCmdSetLineWidth")
	public static extern function vkCmdSetLineWidth(commandBuffer:VkCommandBuffer, lineWidth:Float):Void;

	@:native("vkCmdSetDepthBias")
	public static extern function vkCmdSetDepthBias(commandBuffer:VkCommandBuffer, depthBiasConstantFactor:Float, depthBiasClamp:Float,
		depthBiasSlopeFactor:Float):Void;

	@:native("vkCmdSetBlendConstants")
	public static extern function vkCmdSetBlendConstants(commandBuffer:VkCommandBuffer, blendConstants:RawConstPointer<Float>):Void;

	@:native("vkCmdSetDepthBounds")
	public static extern function vkCmdSetDepthBounds(commandBuffer:VkCommandBuffer, minDepthBounds:Float, maxDepthBounds:Float):Void;

	@:native("vkCmdSetStencilCompareMask")
	public static extern function vkCmdSetStencilCompareMask(commandBuffer:VkCommandBuffer, faceMask:VkStencilFaceFlags, compareMask:UInt32):Void;

	@:native("vkCmdSetStencilWriteMask")
	public static extern function vkCmdSetStencilWriteMask(commandBuffer:VkCommandBuffer, faceMask:VkStencilFaceFlags, writeMask:UInt32):Void;

	@:native("vkCmdSetStencilReference")
	public static extern function vkCmdSetStencilReference(commandBuffer:VkCommandBuffer, faceMask:VkStencilFaceFlags, reference:UInt32):Void;

	@:native("vkCmdBindIndexBuffer")
	public static extern function vkCmdBindIndexBuffer(commandBuffer:VkCommandBuffer, buffer:VkBuffer, offset:VkDeviceSize, indexType:VkIndexType):Void;

	@:native("vkCmdBindVertexBuffers")
	public static extern function vkCmdBindVertexBuffers(commandBuffer:VkCommandBuffer, firstBinding:UInt32, bindingCount:UInt32,
		pBuffers:RawConstPointer<VkBuffer>, pOffsets:RawConstPointer<VkDeviceSize>):Void;

	@:native("vkCmdDraw")
	public static extern function vkCmdDraw(commandBuffer:VkCommandBuffer, vertexCount:UInt32, instanceCount:UInt32, firstVertex:UInt32,
		firstInstance:UInt32):Void;

	@:native("vkCmdDrawIndexed")
	public static extern function vkCmdDrawIndexed(commandBuffer:VkCommandBuffer, indexCount:UInt32, instanceCount:UInt32, firstIndex:UInt32,
		vertexOffset:Int, firstInstance:UInt32):Void;

	@:native("vkCmdDrawIndirect")
	public static extern function vkCmdDrawIndirect(commandBuffer:VkCommandBuffer, buffer:VkBuffer, offset:VkDeviceSize, drawCount:UInt32, stride:UInt32):Void;

	@:native("vkCmdDrawIndexedIndirect")
	public static extern function vkCmdDrawIndexedIndirect(commandBuffer:VkCommandBuffer, buffer:VkBuffer, offset:VkDeviceSize, drawCount:UInt32,
		stride:UInt32):Void;

	@:native("vkCmdBlitImage")
	public static extern function vkCmdBlitImage(commandBuffer:VkCommandBuffer, srcImage:VkImage, srcImageLayout:VkImageLayout, dstImage:VkImage,
		dstImageLayout:VkImageLayout, regionCount:UInt32, pRegions:RawConstPointer<VkImageBlit>, filter:VkFilter):Void;

	@:native("vkCmdClearDepthStencilImage")
	public static extern function vkCmdClearDepthStencilImage(commandBuffer:VkCommandBuffer, image:VkImage, imageLayout:VkImageLayout,
		pDepthStencil:RawConstPointer<VkClearDepthStencilValue>, rangeCount:UInt32, pRanges:RawConstPointer<VkImageSubresourceRange>):Void;

	@:native("vkCmdClearAttachments")
	public static extern function vkCmdClearAttachments(commandBuffer:VkCommandBuffer, attachmentCount:UInt32,
		pAttachments:RawConstPointer<VkClearAttachment>, rectCount:UInt32, pRects:RawConstPointer<VkClearRect>):Void;

	@:native("vkCmdResolveImage")
	public static extern function vkCmdResolveImage(commandBuffer:VkCommandBuffer, srcImage:VkImage, srcImageLayout:VkImageLayout, dstImage:VkImage,
		dstImageLayout:VkImageLayout, regionCount:UInt32, pRegions:RawConstPointer<VkImageResolve>):Void;

	@:native("vkCmdBeginRenderPass")
	public static extern function vkCmdBeginRenderPass(commandBuffer:VkCommandBuffer, pRenderPassBegin:RawConstPointer<VkRenderPassBeginInfo>,
		contents:VkSubpassContents):Void;

	@:native("vkCmdNextSubpass")
	public static extern function vkCmdNextSubpass(commandBuffer:VkCommandBuffer, contents:VkSubpassContents):Void;

	@:native("vkCmdEndRenderPass")
	public static extern function vkCmdEndRenderPass(commandBuffer:VkCommandBuffer):Void;

	@:native("vkEnumerateInstanceVersion")
	public static extern function vkEnumerateInstanceVersion(pApiVersion:RawPointer<UInt32>):VkResult;

	@:native("vkBindBufferMemory2")
	public static extern function vkBindBufferMemory2(device:VkDevice, bindInfoCount:UInt32, pBindInfos:RawConstPointer<VkBindBufferMemoryInfo>):VkResult;

	@:native("vkBindImageMemory2")
	public static extern function vkBindImageMemory2(device:VkDevice, bindInfoCount:UInt32, pBindInfos:RawConstPointer<VkBindImageMemoryInfo>):VkResult;

	@:native("vkGetDeviceGroupPeerMemoryFeatures")
	public static extern function vkGetDeviceGroupPeerMemoryFeatures(device:VkDevice, heapIndex:UInt32, localDeviceIndex:UInt32, remoteDeviceIndex:UInt32,
		pPeerMemoryFeatures:RawPointer<VkPeerMemoryFeatureFlags>):Void;

	@:native("vkCmdSetDeviceMask")
	public static extern function vkCmdSetDeviceMask(commandBuffer:VkCommandBuffer, deviceMask:UInt32):Void;

	@:native("vkEnumeratePhysicalDeviceGroups")
	public static extern function vkEnumeratePhysicalDeviceGroups(instance:VkInstance, pPhysicalDeviceGroupCount:RawPointer<UInt32>,
		pPhysicalDeviceGroupProperties:RawPointer<VkPhysicalDeviceGroupProperties>):VkResult;

	@:native("vkGetImageMemoryRequirements2")
	public static extern function vkGetImageMemoryRequirements2(device:VkDevice, pInfo:RawConstPointer<VkImageMemoryRequirementsInfo2>,
		pMemoryRequirements:RawPointer<VkMemoryRequirements2>):Void;

	@:native("vkGetBufferMemoryRequirements2")
	public static extern function vkGetBufferMemoryRequirements2(device:VkDevice, pInfo:RawConstPointer<VkBufferMemoryRequirementsInfo2>,
		pMemoryRequirements:RawPointer<VkMemoryRequirements2>):Void;

	@:native("vkGetImageSparseMemoryRequirements2")
	public static extern function vkGetImageSparseMemoryRequirements2(device:VkDevice, pInfo:RawConstPointer<VkImageSparseMemoryRequirementsInfo2>,
		pSparseMemoryRequirementCount:RawPointer<UInt32>, pSparseMemoryRequirements:RawPointer<VkSparseImageMemoryRequirements2>):Void;

	@:native("vkGetPhysicalDeviceFeatures2")
	public static extern function vkGetPhysicalDeviceFeatures2(physicalDevice:VkPhysicalDevice, pFeatures:RawPointer<VkPhysicalDeviceFeatures2>):Void;

	@:native("vkGetPhysicalDeviceProperties2")
	public static extern function vkGetPhysicalDeviceProperties2(physicalDevice:VkPhysicalDevice, pProperties:RawPointer<VkPhysicalDeviceProperties2>):Void;

	@:native("vkGetPhysicalDeviceFormatProperties2")
	public static extern function vkGetPhysicalDeviceFormatProperties2(physicalDevice:VkPhysicalDevice, format:VkFormat,
		pFormatProperties:RawPointer<VkFormatProperties2>):Void;

	@:native("vkGetPhysicalDeviceImageFormatProperties2")
	public static extern function vkGetPhysicalDeviceImageFormatProperties2(physicalDevice:VkPhysicalDevice,
		pImageFormatInfo:RawConstPointer<VkPhysicalDeviceImageFormatInfo2>, pImageFormatProperties:RawPointer<VkImageFormatProperties2>):VkResult;

	@:native("vkGetPhysicalDeviceQueueFamilyProperties2")
	public static extern function vkGetPhysicalDeviceQueueFamilyProperties2(physicalDevice:VkPhysicalDevice, pQueueFamilyPropertyCount:UInt32,
		pQueueFamilyProperties:VkQueueFamilyProperties2):Void;

	@:native("vkGetPhysicalDeviceMemoryProperties2")
	public static extern function vkGetPhysicalDeviceMemoryProperties2(physicalDevice:VkPhysicalDevice,
		pMemoryProperties:RawPointer<VkPhysicalDeviceMemoryProperties2>):Void;

	@:native("vkGetPhysicalDeviceSparseImageFormatProperties2")
	public static extern function vkGetPhysicalDeviceSparseImageFormatProperties2(physicalDevice:VkPhysicalDevice,
		pFormatInfo:RawConstPointer<VkPhysicalDeviceSparseImageFormatInfo2>, pPropertyCount:RawPointer<UInt32>,
		pProperties:RawPointer<VkSparseImageFormatProperties2>):Void;

	@:native("vkTrimCommandPool")
	public static extern function vkTrimCommandPool(device:VkDevice, commandPool:VkCommandPool, flags:VkCommandPoolTrimFlags):Void;

	@:native("vkGetDeviceQueue2")
	public static extern function vkGetDeviceQueue2(device:VkDevice, pQueueInfo:RawConstPointer<VkDeviceQueueInfo2>, pQueue:VkQueue):Void;

	@:native("vkGetPhysicalDeviceExternalBufferProperties")
	public static extern function vkGetPhysicalDeviceExternalBufferProperties(physicalDevice:VkPhysicalDevice,
		pExternalBufferInfo:RawConstPointer<VkPhysicalDeviceExternalBufferInfo>, pExternalBufferProperties:RawPointer<VkExternalBufferProperties>):Void;

	@:native("vkGetPhysicalDeviceExternalFenceProperties")
	public static extern function vkGetPhysicalDeviceExternalFenceProperties(physicalDevice:VkPhysicalDevice,
		pExternalFenceInfo:RawConstPointer<VkPhysicalDeviceExternalFenceInfo>, pExternalFenceProperties:RawPointer<VkExternalFenceProperties>):Void;

	@:native("vkGetPhysicalDeviceExternalSemaphoreProperties")
	public static extern function vkGetPhysicalDeviceExternalSemaphoreProperties(physicalDevice:VkPhysicalDevice,
		pExternalSemaphoreInfo:RawConstPointer<VkPhysicalDeviceExternalSemaphoreInfo>,
		pExternalSemaphoreProperties:RawPointer<VkExternalSemaphoreProperties>):Void;

	@:native("vkCmdDispatchBase")
	public static extern function vkCmdDispatchBase(commandBuffer:VkCommandBuffer, baseGroupX:UInt32, baseGroupY:UInt32, baseGroupZ:UInt32,
		groupCountX:UInt32, groupCountY:UInt32, groupCountZ:UInt32):Void;

	@:native("vkCreateDescriptorUpdateTemplate")
	public static extern function vkCreateDescriptorUpdateTemplate(device:VkDevice, pCreateInfo:RawConstPointer<VkDescriptorUpdateTemplateCreateInfo>,
		pAllocator:RawConstPointer<VkAllocationCallbacks>, pDescriptorUpdateTemplate:RawPointer<VkDescriptorUpdateTemplate>):VkResult;

	@:native("vkDestroyDescriptorUpdateTemplate")
	public static extern function vkDestroyDescriptorUpdateTemplate(device:VkDevice, descriptorUpdateTemplate:VkDescriptorUpdateTemplate,
		pAllocator:RawConstPointer<VkAllocationCallbacks>):Void;

	@:native("vkUpdateDescriptorSetWithTemplate")
	public static extern function vkUpdateDescriptorSetWithTemplate(device:VkDevice, descriptorSet:VkDescriptorSet,
		descriptorUpdateTemplate:VkDescriptorUpdateTemplate, pData:RawConstPointer<cpp.Void>):Void;

	@:native("vkGetDescriptorSetLayoutSupport")
	public static extern function vkGetDescriptorSetLayoutSupport(device:VkDevice, pCreateInfo:RawConstPointer<VkDescriptorSetLayoutCreateInfo>,
		pSupport:RawPointer<VkDescriptorSetLayoutSupport>):Void;

	@:native("vkCreateSamplerYcbcrConversion")
	public static extern function vkCreateSamplerYcbcrConversion(device:VkDevice, pCreateInfo:RawConstPointer<VkSamplerYcbcrConversionCreateInfo>,
		pAllocator:RawConstPointer<VkAllocationCallbacks>, pYcbcrConversion:RawPointer<VkSamplerYcbcrConversion>):VkResult;

	@:native("vkDestroySamplerYcbcrConversion")
	public static extern function vkDestroySamplerYcbcrConversion(device:VkDevice, ycbcrConversion:VkSamplerYcbcrConversion,
		pAllocator:RawConstPointer<VkAllocationCallbacks>):Void;

	@:native("vkResetQueryPool")
	public static extern function vkResetQueryPool(device:VkDevice, queryPool:VkQueryPool, firstQuery:UInt32, queryCount:UInt32):Void;

	@:native("vkGetSemaphoreCounterValue")
	public static extern function vkGetSemaphoreCounterValue(device:VkDevice, semaphore:VkSemaphore, pValue:RawPointer<UInt64>):VkResult;

	@:native("vkWaitSemaphores")
	public static extern function vkWaitSemaphores(device:VkDevice, pWaitInfo:RawConstPointer<VkSemaphoreWaitInfo>, timeout:UInt64):VkResult;

	@:native("vkSignalSemaphore")
	public static extern function vkSignalSemaphore(device:VkDevice, pSignalInfo:RawConstPointer<VkSemaphoreSignalInfo>):VkResult;

	@:native("vkGetBufferDeviceAddress")
	public static extern function vkGetBufferDeviceAddress(device:VkDevice, pInfo:RawConstPointer<VkBufferDeviceAddressInfo>):VkDeviceAddress;

	@:native("vkGetBufferOpaqueCaptureAddress")
	public static extern function vkGetBufferOpaqueCaptureAddress(device:VkDevice, pInfo:RawConstPointer<VkBufferDeviceAddressInfo>):UInt64;

	@:native("vkGetDeviceMemoryOpaqueCaptureAddress")
	public static extern function vkGetDeviceMemoryOpaqueCaptureAddress(device:VkDevice, pInfo:RawConstPointer<VkDeviceMemoryOpaqueCaptureAddressInfo>):UInt64;

	@:native("vkCmdDrawIndirectCount")
	public static extern function vkCmdDrawIndirectCount(commandBuffer:VkCommandBuffer, buffer:VkBuffer, offset:VkDeviceSize, countBuffer:VkBuffer,
		countBufferOffset:VkDeviceSize, maxDrawCount:UInt32, stride:UInt32):Void;

	@:native("vkCmdDrawIndexedIndirectCount")
	public static extern function vkCmdDrawIndexedIndirectCount(commandBuffer:VkCommandBuffer, buffer:VkBuffer, offset:VkDeviceSize, countBuffer:VkBuffer,
		countBufferOffset:VkDeviceSize, maxDrawCount:UInt32, stride:UInt32):Void;

	@:native("vkCreateRenderPass2")
	public static extern function vkCreateRenderPass2(device:VkDevice, pCreateInfo:RawConstPointer<VkRenderPassCreateInfo2>,
		pAllocator:RawConstPointer<VkAllocationCallbacks>, pRenderPass:RawPointer<VkRenderPass>):VkResult;

	@:native("vkCmdBeginRenderPass2")
	public static extern function vkCmdBeginRenderPass2(commandBuffer:VkCommandBuffer, pRenderPassBegin:RawConstPointer<VkRenderPassBeginInfo>,
		pSubpassBeginInfo:RawConstPointer<VkSubpassBeginInfo>):Void;

	@:native("vkCmdNextSubpass2")
	public static extern function vkCmdNextSubpass2(commandBuffer:VkCommandBuffer, pSubpassBeginInfo:RawConstPointer<VkSubpassBeginInfo>,
		pSubpassEndInfo:RawConstPointer<VkSubpassEndInfo>):Void;

	@:native("vkCmdEndRenderPass2")
	public static extern function vkCmdEndRenderPass2(commandBuffer:VkCommandBuffer, pSubpassEndInfo:RawConstPointer<VkSubpassEndInfo>):Void;

	// SURFACE
	@:native("vkDestroySurfaceKHR")
	public static extern function vkDestroySurfaceKHR(instance:VkInstance, surface:VkSurfaceKHR, pAllocator:RawConstPointer<VkAllocationCallbacks>):Void;

	@:native("vkGetPhysicalDeviceSurfaceSupportKHR")
	public static extern function vkGetPhysicalDeviceSurfaceSupportKHR(physicalDevice:VkPhysicalDevice, queueFamilyIndex:UInt32, surface:VkSurfaceKHR,
		pSupported:RawPointer<VkBool32>):VkResult;

	@:native("vkGetPhysicalDeviceSurfaceCapabilitiesKHR")
	public static extern function vkGetPhysicalDeviceSurfaceCapabilitiesKHR(physicalDevice:VkPhysicalDevice, surface:VkSurfaceKHR,
		pSurfaceCapabilities:RawPointer<VkSurfaceCapabilitiesKHR>):VkResult;

	@:native("vkGetPhysicalDeviceSurfaceFormatsKHR")
	public static extern function vkGetPhysicalDeviceSurfaceFormatsKHR(physicalDevice:VkPhysicalDevice, surface:VkSurfaceKHR,
		pSurfaceFormatCount:RawPointer<UInt32>, pSurfaceFormats:RawPointer<VkSurfaceFormatKHR>):VkResult;

	@:native("vkGetPhysicalDeviceSurfacePresentModesKHR")
	public static extern function vkGetPhysicalDeviceSurfacePresentModesKHR(physicalDevice:VkPhysicalDevice, surface:VkSurfaceKHR,
		pPresentModeCount:RawPointer<UInt32>, pPresentModes:RawPointer<VkPresentModeKHR>):VkResult;

	// SWAPCHAIN
	@:native("vkCreateSwapchainKHR")
	public static extern function vkCreateSwapchainKHR(device:VkDevice, pCreateInfo:RawConstPointer<VkSwapchainCreateInfoKHR>,
		pAllocator:RawConstPointer<VkAllocationCallbacks>, pSwapchain:RawPointer<VkSwapchainKHR>):VkResult;

	@:native("vkDestroySwapchainKHR")
	public static extern function vkDestroySwapchainKHR(device:VkDevice, swapchain:VkSwapchainKHR, pAllocator:RawConstPointer<VkAllocationCallbacks>):Void;

	@:native("vkGetSwapchainImagesKHR")
	public static extern function vkGetSwapchainImagesKHR(device:VkDevice, swapchain:VkSwapchainKHR, pSwapchainImageCount:RawPointer<UInt32>,
		pSwapchainImages:RawPointer<VkImage>):VkResult;

	@:native("vkAcquireNextImageKHR")
	public static extern function vkAcquireNextImageKHR(device:VkDevice, swapchain:VkSwapchainKHR, timeout:UInt64, semaphore:VkSemaphore, fence:VkFence,
		pImageIndex:RawPointer<UInt32>):VkResult;

	@:native("vkQueuePresentKHR")
	public static extern function vkQueuePresentKHR(queue:VkQueue, pPresentInfo:RawConstPointer<VkPresentInfoKHR>):VkResult;

	@:native("vkGetDeviceGroupPresentCapabilitiesKHR")
	public static extern function vkGetDeviceGroupPresentCapabilitiesKHR(device:VkDevice,
		pDeviceGroupPresentCapabilities:RawConstPointer<VkDeviceGroupPresentCapabilitiesKHR>):VkResult;

	@:native("vkGetDeviceGroupSurfacePresentModesKHR")
	public static extern function vkGetDeviceGroupSurfacePresentModesKHR(device:VkDevice, surface:VkSurfaceKHR,

		pModes:RawPointer<VkDeviceGroupPresentModeFlagsKHR>):VkResult;
	@:native("vkGetPhysicalDevicePresentRectanglesKHR")
	public static extern function vkGetPhysicalDevicePresentRectanglesKHR(physicalDevice:VkPhysicalDevice, surface:VkSurfaceKHR,
		pRectCount:RawPointer<UInt32>, pRects:RawPointer<VkRect2D>):VkResult;
		
	@:native("vkAcquireNextImage2KHR")
	public static extern function vkAcquireNextImage2KHR(device:VkDevice, pAcquireInfo:RawConstPointer<VkAcquireNextImageInfoKHR>,
		pImageIndex:RawPointer<UInt32>):VkResult;
}
