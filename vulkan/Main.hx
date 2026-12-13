package vulkan;

import cpp.ConstPointer;
import cpp.Pointer;
import cpp.UInt32;
import vulkan.VkFuncs;
import vulkan.Volk;
import vulkan.VkTypes.VkInstance;
import cpp.RawPointer;
import cpp.RawConstPointer;
import cpp.NativeString;
import vulkan.VkStructs;
import vulkan.VkFlagbits;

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
        var devices = VkFuncs.null_handle();
        VkFuncs.vkEnumeratePhysicalDevices(instance, RawPointer.addressOf(deviceCount), null);

        trace('Devices: $deviceCount');

        /*var properties:VkPhysicalDeviceProperties = VkFuncs.null_handle();

        for (i in 0...deviceCount)
        {
            VkFuncs.vkGetPhysicalDeviceProperties(RawPointer.addressOf(devices)[i], RawPointer.addressOf(properties));

            trace('Device name: ${NativeString.fromPointer(ConstPointer.fromRaw(properties.deviceName))}');
            trace('Device API: ${properties.apiVersion}');
        }*/

        VkFuncs.vkDestroyInstance(instance, null);
        return;
	}
}
