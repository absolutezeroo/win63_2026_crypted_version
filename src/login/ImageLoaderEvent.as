package login
{
   import flash.display.Loader;
   import flash.events.Event;
   
   public class ImageLoaderEvent extends Event
   {
      
      private var _SafeStr_4607:Loader;
      
      private var _SafeStr_5520:String;
      
      public function ImageLoaderEvent(param1:String, param2:Loader, param3:String)
      {
         _SafeStr_4607 = param2;
         _SafeStr_5520 = param3;
         super(param1,false,false);
      }
      
      public function get loader() : Loader
      {
         return _SafeStr_4607;
      }
      
      public function get url() : String
      {
         return _SafeStr_5520;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4607 = "_-4W"
 * @identifier _SafeStr_5520 = "_-57"
 */
