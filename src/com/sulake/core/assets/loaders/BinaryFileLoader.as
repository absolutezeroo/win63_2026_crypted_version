package com.sulake.core.assets.loaders
{
   import com.sulake.core.utils.Resources;
   import flash.events.Event;
   import flash.events.SecurityErrorEvent;
   import flash.events.TimerEvent;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.utils.ByteArray;
   import flash.utils.Timer;
   
   public class BinaryFileLoader extends _SafeCls_1895 implements _SafeCls_1896
   {
      
      protected var _SafeStr_5520:String;
      
      protected var _SafeStr_4778:String;
      
      protected var _SafeStr_4556:Object;
      
      protected var _SafeStr_4607:URLLoader;
      
      private var _SafeStr_4872:int;
      
      public function BinaryFileLoader(param1:String, param2:URLRequest = null, param3:int = -1)
      {
         super();
         _SafeStr_5520 = param2?.url;
         _SafeStr_4778 = param1;
         _SafeStr_4607 = new URLLoader();
         _SafeStr_4607.dataFormat = "binary";
         _SafeStr_4607.addEventListener("complete",loadEventHandler);
         _SafeStr_4607.addEventListener("unload",loadEventHandler);
         _SafeStr_4607.addEventListener("httpStatus",loadEventHandler);
         _SafeStr_4607.addEventListener("progress",loadEventHandler);
         _SafeStr_4607.addEventListener("ioError",loadEventHandler);
         _SafeStr_4607.addEventListener("securityError",securityErrorEventHandler);
         _SafeStr_4872 = param3;
         if(param2 != null)
         {
            load(param2);
         }
      }
      
      public function get url() : String
      {
         return _SafeStr_5520;
      }
      
      public function get content() : Object
      {
         return _SafeStr_4556 ? _SafeStr_4556 : (_SafeStr_4607 ? _SafeStr_4607.data : null);
      }
      
      public function get bytes() : ByteArray
      {
         var _loc1_:ByteArray = null;
         if(_SafeStr_4607)
         {
            if(_SafeStr_4607.data is ByteArray)
            {
               return _SafeStr_4607.data;
            }
            if(_SafeStr_4607.data is String)
            {
               _loc1_ = new ByteArray();
               _loc1_.writeUTFBytes(_SafeStr_4607.data);
               return _loc1_;
            }
         }
         return null;
      }
      
      public function get mimeType() : String
      {
         return _SafeStr_4778;
      }
      
      public function get bytesLoaded() : uint
      {
         return _SafeStr_4607 ? _SafeStr_4607.bytesLoaded : 0;
      }
      
      public function get bytesTotal() : uint
      {
         return _SafeStr_4607 ? _SafeStr_4607.bytesTotal : 0;
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function load(param1:URLRequest) : void
      {
         var _loc2_:Timer = null;
         _SafeStr_5520 = param1.url;
         _SafeStr_4556 = null;
         _retries = 0;
         _SafeStr_4607.dataFormat = "binary";
         _SafeStr_4556 = Resources._SafeStr_4547(param1.url) as String;
         if(_SafeStr_4556)
         {
            _loc2_ = new Timer(10,1);
            _loc2_.addEventListener("timer",timerEventHandler);
            _loc2_.start();
            return;
         }
         _SafeStr_4607.load(param1);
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
               }
               catch(e:Error)
               {
               }
               _SafeStr_4607.load(new URLRequest(_SafeStr_5520 + (_SafeStr_5520.indexOf("?") == -1 ? "?" : "&") + "retry=" + _retries));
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
            _SafeStr_4607.removeEventListener("complete",loadEventHandler);
            _SafeStr_4607.removeEventListener("unload",loadEventHandler);
            _SafeStr_4607.removeEventListener("httpStatus",loadEventHandler);
            _SafeStr_4607.removeEventListener("progress",loadEventHandler);
            _SafeStr_4607.removeEventListener("ioError",loadEventHandler);
            _SafeStr_4607.removeEventListener("securityError",securityErrorEventHandler);
            try
            {
               _SafeStr_4607.close();
            }
            catch(e:Error)
            {
            }
            _SafeStr_4607 = null;
            _SafeStr_4778 = null;
            _SafeStr_4556 = null;
            _SafeStr_5520 = null;
         }
      }
      
      private function securityErrorEventHandler(param1:SecurityErrorEvent) : void
      {
         if(!_disposed)
         {
            loadEventHandler(param1);
         }
      }
      
      private function timerEventHandler(param1:TimerEvent) : void
      {
         var _loc2_:Timer = param1.target as Timer;
         if(_loc2_)
         {
            _loc2_.stop();
            _loc2_.removeEventListener("timer",timerEventHandler);
         }
         if(!_disposed)
         {
            loadEventHandler(new Event("complete"));
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1895 = "_-t1o"
 * @identifier _SafeCls_1896 = "_-r1B"
 * @identifier _SafeStr_4547 = "get"
 * @identifier _SafeStr_4556 = "_-Y2w"
 * @identifier _SafeStr_4607 = "_-4W"
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_5520 = "_-57"
 * @identifier _SafeStr_9388 = "_-X26"
 */
