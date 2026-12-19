package vulkan;

import cpp.UInt64;
import cpp.UInt32;

//classes to represent a cpp.Void pointer :dying flower:

@:include("vulkan/vulkan_core.h")
@:native("VkInstance")
extern class VkInstance {}

@:include("vulkan/vulkan_core.h")
@:native("VkPhysicalDevice")
extern class VkPhysicalDevice {}

@:include("vulkan/vulkan_core.h")
@:native("VkDevice")
extern class VkDevice {}

@:include("vulkan/vulkan_core.h")
@:native("VkQueue")
extern class VkQueue {}

@:include("vulkan/vulkan_core.h")
@:native("VkSemaphore")
extern class VkSemaphore {}

@:include("vulkan/vulkan_core.h")
@:native("VkCommandBuffer")
extern class VkCommandBuffer {}

@:include("vulkan/vulkan_core.h")
@:native("VkFence")
extern class VkFence {}

@:include("vulkan/vulkan_core.h")
@:native("VkDeviceMemory")
extern class VkDeviceMemory {}

@:include("vulkan/vulkan_core.h")
@:native("VkBuffer")
extern class VkBuffer {}

@:include("vulkan/vulkan_core.h")
@:native("VkImage")
extern class VkImage {}

@:include("vulkan/vulkan_core.h")
@:native("VkQueryPool")
extern class VkQueryPool {}

@:include("vulkan/vulkan_core.h")
@:native("VkImageView")
extern class VkImageView {}

@:include("vulkan/vulkan_core.h")
@:native("VkCommandPool")
extern class VkCommandPool {}

@:include("vulkan/vulkan_core.h")
@:native("VkRenderPass")
extern class VkRenderPass {}

@:include("vulkan/vulkan_core.h")
@:native("VkFramebuffer")
extern class VkFramebuffer {}

@:include("vulkan/vulkan_core.h")
@:native("VkEvent")
extern class VkEvent {}

@:include("vulkan/vulkan_core.h")
@:native("VkBufferView")
extern class VkBufferView {}

@:include("vulkan/vulkan_core.h")
@:native("VkShaderModule")
extern class VkShaderModule {}

@:include("vulkan/vulkan_core.h")
@:native("VkPipelineCache")
extern class VkPipelineCache {}

@:include("vulkan/vulkan_core.h")
@:native("VkPipeline")
extern class VkPipeline {}

@:include("vulkan/vulkan_core.h")
@:native("VkPipelineLayout")
extern class VkPipelineLayout {}

@:include("vulkan/vulkan_core.h")
@:native("VkDescriptorSetLayout")
extern class VkDescriptorSetLayout {}

@:include("vulkan/vulkan_core.h")
@:native("VkSampler")
extern class VkSampler {}

@:include("vulkan/vulkan_core.h")
@:native("VkDescriptorSet")
extern class VkDescriptorSet {}

@:include("vulkan/vulkan_core.h")
@:native("VkDescriptorPool")
extern class VkDescriptorPool {}

@:include("vulkan/vulkan_core.h")
@:native("VkSurfaceKHR")
extern class VkSurfaceKHR {}

@:include("vulkan/vulkan_core.h")
@:native("VkSwapchainKHR")
extern class VkSwapchainKHR {}

@:include("vulkan/vulkan_core.h")
@:native("VkDescriptorUpdateTemplate")
extern class VkDescriptorUpdateTemplate {}

@:include("vulkan/vulkan_core.h")
@:native("VkSamplerYcbcrConversion")
extern class VkSamplerYcbcrConversion {}

@:include("vulkan/vulkan_core.h")
@:native("VkDeviceSize")
typedef VkDeviceSize = UInt64;

@:include("vulkan/vulkan_core.h")
@:native("VkSampleMask")
typedef VkSampleMask = UInt32;

@:include("vulkan/vulkan_core.h")
@:native("VkDeviceAddress")
typedef VkDeviceAddress = UInt64;