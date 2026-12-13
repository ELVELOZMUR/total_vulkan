package vulkan;

import vulkan.VkStructs;
import cpp.RawPointer;
import cpp.UInt32;
import vulkan.VkEnums;
import vulkan.VkTypes;

@:include("Volk/volk.c")
@:native("Volk")
extern class Volk {
	/**
	 * Initialize library by loading loader:Vulkan; call this function before creating the Vulkan instance.
	 *
	 * Returns VK_SUCCESS on success and VK_ERROR_INITIALIZATION_FAILED otherwise.
	 */
	@:native("volkInitialize")
	public static function volkInitialize():VkResult;

	/**
	 * Initialize library by providing a custom handler to load global symbols.
	 *
	 * This function can be used instead of volkInitialize.
	 * The handler function pointer will be asked to load global Vulkan symbols which require no instance
	 * (such as vkCreateInstance, vkEnumerateInstance* and vkEnumerateInstanceVersion if available).
	 */
	@:native("volkInitializeCustom")
	public static function volkInitializeCustom(handler:PFN_vkGetInstanceProcAddr):Void;

	/**
	 * Finalize library by unloading Vulkan loader and resetting global symbols to NULL.
	 *
	 * This function does not need to be called on process exit (as loader will be unloaded automatically) or if volkInitialize failed.
	 * In general this function is optional to call but may be useful in rare cases eg if volk needs to be reinitialized multiple times.
	 */
	@:native("volkFinalize")
	public static function volkFinalize():Void;

	/**
	 * Get Vulkan instance version supported by the Vulkan loader, or 0 if Vulkan isn't supported
	 *
	 * Returns 0 if volkInitialize wasn't called or failed.
	 */
	@:native("volkGetInstanceVersion")
	public static function volkGetInstanceVersion():UInt32;

	/**
	 * Load global function pointers using application-created VkInstance; call this function after creating the Vulkan instance.
	 */
	@:native("volkLoadInstance")
	public static function volkLoadInstance(instance:VkInstance):Void;

	/**
	 * Load global function pointers using application-created VkInstance; call this function after creating the Vulkan instance.
	 * Skips loading device-based function pointers, requires usage of volkLoadDevice afterwards.
	 */
	@:native("volkLoadInstanceOnly")
	public static function volkLoadInstanceOnly(instance:VkInstance):Void;

	/**
	 * Load global function pointers using application-created VkDevice; call this function after creating the Vulkan device.
	 *
	 * Note: this is not suitable for applications that want to use multiple VkDevice objects concurrently.
	 */
	@:native("volkLoadDevice")
	public static function volkLoadDevice(device:VkDevice):Void;

	/**
	 * Return last VkInstance for which global function pointers have been loaded via volkLoadInstance(),
	 * or VK_NULL_HANDLE if volkLoadInstance() has not been called.
	 */
	@:native("volkGetLoadedInstance")
	public static function volkGetLoadedInstance():VkInstance;

	/**
	 * Return last VkDevice for which global function pointers have been loaded via volkLoadDevice(),
	 * or VK_NULL_HANDLE if volkLoadDevice() has not been called.
	 */
	@:native("volkGetLoadedDevice")
	public static function volkGetLoadedDevice():VkDevice;

	/**
	 * Load function pointers using application-created VkInstance into a table.
	 * Application should use function pointers from that table instead of using global function pointers.
	 */
	@:native("volkLoadInstanceTable")
	public static function volkLoadInstanceTable(table:RawPointer<VolkInstanceTable>, instance:VkInstance):Void;

	/**
	 * Load function pointers using application-created VkDevice into a table.
	 * Application should use function pointers from that table instead of using global function pointers.
	 */
	@:native("volkLoadDeviceTable")
	public static function volkLoadDeviceTable(table:RawPointer<VolkDeviceTable>, device:VkDevice):Void;
}

// i am NOT copying all of that

/**
 * Instance-specific function pointer table
 */
@:structAccess
@:native("VolkInstanceTable")
extern class VolkInstanceTable {}

/**
 * Device-specific function pointer table
 */
@:structAccess
@:native("VolkDeviceTable")
extern class VolkDeviceTable {}
