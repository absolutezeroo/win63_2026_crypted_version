package com.sulake.core.assets.loaders
{
   import flash.media.Sound;
   import flash.net.URLRequest;
   import flash.utils.ByteArray;
   
   public class SoundFileLoader extends _SafeCls_1895 implements _SafeCls_1896
   {
      
      protected var _SafeStr_5520:String;
      
      protected var _SafeStr_4778:String;
      
      protected var _SafeStr_4768:Sound;
      
      private var _SafeStr_4872:int;
      
      public function SoundFileLoader(param1:String, param2:URLRequest = null, param3:int = -1)
      {
         super();
         _SafeStr_5520 = param2?.url;
         _SafeStr_4778 = param1;
         _SafeStr_4768 = new Sound(null,null);
         _SafeStr_4768.addEventListener("id3",loadEventHandler);
         _SafeStr_4768.addEventListener("open",loadEventHandler);
         _SafeStr_4768.addEventListener("complete",loadEventHandler);
         _SafeStr_4768.addEventListener("ioError",loadEventHandler);
         _SafeStr_4768.addEventListener("progress",loadEventHandler);
         _SafeStr_4872 = param3;
         if(param2 != null)
         {
            this.load(param2);
         }
      }
      
      public function get url() : String
      {
         return _SafeStr_5520;
      }
      
      public function get content() : Object
      {
         return _SafeStr_4768;
      }
      
      public function get bytes() : ByteArray
      {
         var _loc1_:ByteArray = new ByteArray();
         _SafeStr_4768.extract(_loc1_,_SafeStr_4768.length);
         return _loc1_;
      }
      
      public function get mimeType() : String
      {
         return _SafeStr_4778;
      }
      
      public function get bytesLoaded() : uint
      {
         return _SafeStr_4768 ? _SafeStr_4768.bytesLoaded : 0;
      }
      
      public function get bytesTotal() : uint
      {
         return _SafeStr_4768 ? _SafeStr_4768.bytesTotal : 0;
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      override public function dispose() : void
      {
         if(!disposed)
         {
            _SafeStr_4768.removeEventListener("id3",loadEventHandler);
            _SafeStr_4768.removeEventListener("open",loadEventHandler);
            _SafeStr_4768.removeEventListener("complete",loadEventHandler);
            _SafeStr_4768.removeEventListener("ioError",loadEventHandler);
            _SafeStr_4768.removeEventListener("progress",loadEventHandler);
            _SafeStr_4768 = null;
            _SafeStr_4778 = null;
            _SafeStr_5520 = null;
            super.dispose();
         }
      }
      
      public function load(param1:URLRequest) : void
      {
         _SafeStr_5520 = param1.url;
         _SafeStr_4768.load(param1,null);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1895 = "_-t1o"
 * @identifier _SafeCls_1896 = "_-r1B"
 * @identifier _SafeStr_4768 = "_-C1V"
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_5520 = "_-57"
 */
