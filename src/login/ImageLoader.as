package login
{
   import flash.display.Loader;
   import flash.events.ErrorEvent;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.net.URLRequest;
   
   public class ImageLoader extends EventDispatcher
   {
      
      private var _SafeStr_4607:Loader;
      
      private var _SafeStr_5520:String;
      
      public function ImageLoader(param1:Loader, param2:String)
      {
         super();
         _SafeStr_4607 = param1;
         _SafeStr_5520 = param2;
         var _loc3_:URLRequest = new URLRequest(param2);
         param1.load(_loc3_);
         param1.contentLoaderInfo.addEventListener("complete",avatarImageLoadCompleteHandler);
         param1.contentLoaderInfo.addEventListener("error",onImageError);
         param1.contentLoaderInfo.addEventListener("ioError",onImageError);
         param1.contentLoaderInfo.addEventListener("securityError",onImageError);
      }
      
      public static function CreateLoader(param1:Loader, param2:String, param3:Function) : ImageLoader
      {
         var _loc4_:ImageLoader = new ImageLoader(param1,param2);
         _loc4_.addEventListener("complete",param3);
         return _loc4_;
      }
      
      private function avatarImageLoadCompleteHandler(param1:Event) : void
      {
         _SafeCls_51.log("[ImageLoader] Loaded image " + _SafeStr_5520);
         dispatchEvent(new ImageLoaderEvent("complete",_SafeStr_4607,_SafeStr_5520));
      }
      
      private function onImageError(param1:ErrorEvent) : void
      {
         _SafeCls_51.log("[ImageLoader] Failed to load image " + param1.text);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeStr_4607 = "_-4W"
 * @identifier _SafeStr_5520 = "_-57"
 */
