package com.sulake.core.assets.loaders
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.Loader;
   import flash.display.PNGEncoderOptions;
   import flash.events.Event;
   import flash.net.URLRequest;
   import flash.system.LoaderContext;
   import flash.utils.ByteArray;
   
   public class BitmapFileLoader extends _SafeCls_1895 implements _SafeCls_1896
   {
      
      protected var _SafeStr_5520:String;
      
      protected var _SafeStr_4778:String;
      
      protected var _SafeStr_4607:Loader;
      
      protected var _SafeStr_6624:LoaderContext;
      
      private var _SafeStr_4872:int = -1;
      
      public function BitmapFileLoader(param1:String, param2:URLRequest = null, param3:int = -1)
      {
         super();
         _SafeStr_5520 = param2?.url;
         _SafeStr_4778 = param1;
         _SafeStr_4607 = new Loader();
         _SafeStr_6624 = new LoaderContext();
         _SafeStr_6624.checkPolicyFile = false;
         _SafeStr_4607.contentLoaderInfo.addEventListener("complete",completeEventHandler);
         _SafeStr_4607.contentLoaderInfo.addEventListener("unload",loadEventHandler);
         _SafeStr_4607.contentLoaderInfo.addEventListener("httpStatus",loadEventHandler);
         _SafeStr_4607.contentLoaderInfo.addEventListener("progress",loadEventHandler);
         _SafeStr_4607.contentLoaderInfo.addEventListener("ioError",loadEventHandler);
         _SafeStr_4607.contentLoaderInfo.addEventListener("securityError",loadEventHandler);
         _SafeStr_4872 = param3;
         if(param2 != null && param2.url != null)
         {
            _SafeStr_4607.load(param2,_SafeStr_6624);
         }
      }
      
      public function get url() : String
      {
         return _SafeStr_5520;
      }
      
      public function get content() : Object
      {
         return _SafeStr_4607 ? _SafeStr_4607.content : null;
      }
      
      public function get bytes() : ByteArray
      {
         var _loc2_:Bitmap = content as Bitmap;
         if(_loc2_ == null)
         {
            return null;
         }
         var _loc1_:BitmapData = _loc2_.bitmapData;
         return _loc1_.encode(_loc1_.rect,new PNGEncoderOptions());
      }
      
      public function get mimeType() : String
      {
         return _SafeStr_4778;
      }
      
      public function get bytesLoaded() : uint
      {
         return _SafeStr_4607 ? _SafeStr_4607.contentLoaderInfo.bytesLoaded : 0;
      }
      
      public function get bytesTotal() : uint
      {
         return _SafeStr_4607 ? _SafeStr_4607.contentLoaderInfo.bytesTotal : 0;
      }
      
      public function get loaderContext() : LoaderContext
      {
         return _SafeStr_6624;
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function load(param1:URLRequest) : void
      {
         _SafeStr_5520 = param1.url;
         _retries = 0;
         _SafeStr_4607.load(param1,_SafeStr_6624);
      }
      
      override protected function retry() : Boolean
      {
         if(!_disposed)
         {
            if(++_retries <= _SafeStr_9388)
            {
               try
               {
                  _SafeStr_4607.close();
                  _SafeStr_4607.unload();
               }
               catch(e:Error)
               {
               }
               _SafeStr_4607.load(new URLRequest(_SafeStr_5520 + (_SafeStr_5520.indexOf("?") == -1 ? "?" : "&") + "retry=" + _retries),_SafeStr_6624);
               return true;
            }
         }
         return false;
      }
      
      override public function dispose() : void
      {
         if(!_disposed)
         {
            super.dispose();
            _SafeStr_4607.contentLoaderInfo.removeEventListener("complete",completeEventHandler);
            _SafeStr_4607.contentLoaderInfo.removeEventListener("unload",loadEventHandler);
            _SafeStr_4607.contentLoaderInfo.removeEventListener("httpStatus",loadEventHandler);
            _SafeStr_4607.contentLoaderInfo.removeEventListener("progress",loadEventHandler);
            _SafeStr_4607.contentLoaderInfo.removeEventListener("ioError",loadEventHandler);
            _SafeStr_4607.contentLoaderInfo.removeEventListener("securityError",loadEventHandler);
            try
            {
               _SafeStr_4607.close();
            }
            catch(e:*)
            {
            }
            _SafeStr_4607.unload();
            _SafeStr_4607 = null;
            _SafeStr_4778 = null;
            _SafeStr_5520 = null;
         }
      }
      
      private function completeEventHandler(param1:Event) : void
      {
         loadEventHandler(param1);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1895 = "_-t1o"
 * @identifier _SafeCls_1896 = "_-r1B"
 * @identifier _SafeStr_4607 = "_-4W"
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_5520 = "_-57"
 * @identifier _SafeStr_6624 = "_-s1X"
 * @identifier _SafeStr_9388 = "_-X26"
 */
