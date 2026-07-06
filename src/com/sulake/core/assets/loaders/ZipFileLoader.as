package com.sulake.core.assets.loaders
{
   import flash.net.URLRequest;
   import flash.net.URLStream;
   import flash.utils.ByteArray;
   
   public class ZipFileLoader extends _SafeCls_1895 implements _SafeCls_1896
   {
      
      protected var _SafeStr_5520:String;
      
      protected var _SafeStr_4778:String;
      
      protected var _SafeStr_4766:URLStream;
      
      protected var _SafeStr_4556:ByteArray;
      
      private var _SafeStr_4872:int;
      
      public function ZipFileLoader(param1:String, param2:URLRequest = null, param3:int = -1)
      {
         super();
         _SafeStr_5520 = param2?.url;
         _SafeStr_4778 = param1;
         _SafeStr_4766 = new URLStream();
         _SafeStr_4766.addEventListener("complete",loadEventHandler);
         _SafeStr_4766.addEventListener("httpStatus",loadEventHandler);
         _SafeStr_4766.addEventListener("ioError",loadEventHandler);
         _SafeStr_4766.addEventListener("open",loadEventHandler);
         _SafeStr_4766.addEventListener("progress",loadEventHandler);
         _SafeStr_4766.addEventListener("securityError",loadEventHandler);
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
         return _SafeStr_4556 ? _SafeStr_4556 : _SafeStr_4766;
      }
      
      public function get bytes() : ByteArray
      {
         if(_SafeStr_4556)
         {
            return _SafeStr_4556;
         }
         var _loc1_:ByteArray = new ByteArray();
         _SafeStr_4766.readBytes(_loc1_);
         return _loc1_;
      }
      
      public function get mimeType() : String
      {
         return _SafeStr_4778;
      }
      
      public function get bytesLoaded() : uint
      {
         return _SafeStr_4766.bytesAvailable;
      }
      
      public function get bytesTotal() : uint
      {
         return _SafeStr_4766.bytesAvailable;
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function load(param1:URLRequest) : void
      {
         _SafeStr_5520 = param1.url;
         _SafeStr_4766.load(param1);
      }
      
      override public function dispose() : void
      {
         if(!_disposed)
         {
            super.dispose();
            _SafeStr_4766.removeEventListener("complete",loadEventHandler);
            _SafeStr_4766.removeEventListener("httpStatus",loadEventHandler);
            _SafeStr_4766.removeEventListener("ioError",loadEventHandler);
            _SafeStr_4766.removeEventListener("open",loadEventHandler);
            _SafeStr_4766.removeEventListener("progress",loadEventHandler);
            _SafeStr_4766.removeEventListener("securityError",loadEventHandler);
            _SafeStr_4766.close();
            _SafeStr_4766 = null;
            _SafeStr_4778 = null;
            _SafeStr_5520 = null;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1895 = "_-t1o"
 * @identifier _SafeCls_1896 = "_-r1B"
 * @identifier _SafeStr_4556 = "_-Y2w"
 * @identifier _SafeStr_4766 = "_-d3"
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_5520 = "_-57"
 */
