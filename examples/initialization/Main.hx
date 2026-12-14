package;

import VkTypes.VkPhysicalDevice;
import cpp.ConstPointer;
import cpp.Pointer;
import cpp.UInt32;
import cpp.RawPointer;
import cpp.RawConstPointer;
import cpp.NativeString;
import vulkan.VkStructs;
import vulkan.VkFlagbits;
import vulkan.VkFuncs;
import vulkan.VkTypes.VkInstance;
import vulkan.Volk;

class Main {
	public static function main() {
		var result = Volk.volkInitialize();
		switch (result) {
			case VK_SUCCESS:
				// nice
			case VK_ERROR_INITIALIZATION_FAILED:
				throw 'VK_ERROR_INITIALIZATION_FAILED';
			default:
				throw 'Somehow we got $result';
		}
		var appInfo = new VkApplicationInfo();
		appInfo.sType = VK_STRUCTURE_TYPE_APPLICATION_INFO;
		appInfo.pNext = null;
		appInfo.pEngineName = NativeString.c_str("THUNDERBIRD");
		appInfo.engineVersion = 1;
		appInfo.applicationVersion = 1;
		appInfo.apiVersion = VkFuncs.version14();

		var info = new VkInstanceCreateInfo();
		info.sType = VK_STRUCTURE_TYPE_INSTANCE_CREATE_INFO;
		info.pNext = null;
		info.flags = VK_INSTANCE_CREATE_ENUMERATE_PORTABILITY_BIT_KHR;
		info.pApplicationInfo = RawConstPointer.addressOf(appInfo);
		info.enabledLayerCount = 0;
		info.ppEnabledLayerNames = null;
		info.enabledExtensionCount = 0;
		info.ppEnabledExtensionNames = null;

		var instance:VkInstance = VkFuncs.null_handle();
		var result = VkFuncs.vkCreateInstance(RawConstPointer.addressOf(info), null, RawPointer.addressOf(instance));
		switch (result) {
			case VK_ERROR_EXTENSION_NOT_PRESENT:
				throw "VK_ERROR_EXTENSION_NOT_PRESENT";
			case VK_ERROR_INITIALIZATION_FAILED:
				throw "VK_ERROR_INITIALIZATION_FAILED";
			case VK_ERROR_LAYER_NOT_PRESENT:
				throw "VK_ERROR_LAYER_NOT_PRESENT";
			case VK_ERROR_INCOMPATIBLE_DRIVER:
				throw "VK_ERROR_INCOMPATIBLE_DRIVER";
			case VK_ERROR_OUT_OF_DEVICE_MEMORY:
				throw "VK_ERROR_OUT_OF_DEVICE_MEMORY";
			case VK_ERROR_OUT_OF_HOST_MEMORY:
				throw "VK_ERROR_OUT_OF_HOST_MEMORY";
			case VK_ERROR_UNKNOWN:
				throw "VK_ERROR_UNKNOWN";
			case VK_ERROR_VALIDATION_FAILED:
				throw "VK_ERROR_VALIDATION_FAILED";
			case VK_SUCCESS:
				// nice
			default:
				throw 'Somehow we got $result';
		}

		Volk.volkLoadInstance(instance);

		var deviceCount:UInt32 = 0;
		var devices:VkPhysicalDevice = VkFuncs.null_handle();
		VkFuncs.vkEnumeratePhysicalDevices(instance, RawPointer.addressOf(deviceCount), null);

		trace('Devices: $deviceCount');
		VkFuncs.vkEnumeratePhysicalDevices(instance, RawPointer.addressOf(deviceCount), RawPointer.addressOf(devices));

		var properties:VkPhysicalDeviceProperties = new VkPhysicalDeviceProperties();
		var ptrDev = Pointer.addressOf(devices);
		for (i in 0...deviceCount) {
			VkFuncs.vkGetPhysicalDeviceProperties(ptrDev[i], RawPointer.addressOf(properties));
			trace('Device name: ${NativeString.fromPointer(ConstPointer.fromRaw(properties.deviceName))}');
			trace('Device API version: ${properties.apiVersion}');
			switch (properties.deviceType) {
				case VK_PHYSICAL_DEVICE_TYPE_CPU:
					trace("VK_PHYSICAL_DEVICE_TYPE_CPU");
				case VK_PHYSICAL_DEVICE_TYPE_DISCRETE_GPU:
					trace("VK_PHYSICAL_DEVICE_TYPE_DISCRETE_GPU");
				case VK_PHYSICAL_DEVICE_TYPE_INTEGRATED_GPU:
					trace("VK_PHYSICAL_DEVICE_TYPE_INTEGRATED_GPU");
				case VK_PHYSICAL_DEVICE_TYPE_OTHER:
					trace("VK_PHYSICAL_DEVICE_TYPE_OTHER");
				case VK_PHYSICAL_DEVICE_TYPE_VIRTUAL_GPU:
					trace("VK_PHYSICAL_DEVICE_TYPE_VIRTUAL_GPU");
				case VK_PHYSICAL_DEVICE_TYPE_MAX_ENUM:
					//nothing?
			}
		}
		
		VkFuncs.vkDestroyInstance(instance, null);
		return;
	}
}
