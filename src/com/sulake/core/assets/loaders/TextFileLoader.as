package com.sulake.core.assets.loaders
{
   import com.probertson.utils._SafeCls_2574;
   import flash.errors.IllegalOperationError;
   import flash.events.Event;
   import flash.net.URLRequest;
   import flash.utils.ByteArray;
   
   public class TextFileLoader extends BinaryFileLoader implements _SafeCls_1896
   {
      
      public function TextFileLoader(param1:String, param2:URLRequest = null, param3:int = -1)
      {
         super(param1,param2,param3);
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
      
      override protected function loadEventHandler(param1:Event) : void
      {
         if(param1.type == "complete")
         {
            unCompress();
         }
         super.loadEventHandler(param1);
      }
      
      private function unCompress() : void
      {
         var _loc2_:ByteArray = null;
         var _loc3_:_SafeCls_2574 = null;
         var _loc1_:String = "";
         if(_SafeStr_4607.data is ByteArray)
         {
            _loc2_ = _SafeStr_4607.data as ByteArray;
            if(_loc2_.length == 0)
            {
               _loc1_ = "";
            }
            else
            {
               try
               {
                  _loc3_ = new _SafeCls_2574();
                  _loc1_ = _loc3_.uncompressToByteArray(_loc2_).toString();
               }
               catch(error:IllegalOperationError)
               {
                  _loc2_.position = 0;
                  _loc1_ = _loc2_.readUTFBytes(_loc2_.length);
               }
            }
            _loc2_.position = 0;
         }
         else
         {
            _loc1_ = _SafeStr_4607.data as String;
         }
         _SafeStr_4607.data = _loc1_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1896 = "_-r1B"
 * @identifier _SafeCls_2574 = "_-46"
 * @identifier _SafeStr_4607 = "_-4W"
 * @identifier _SafeStr_5520 = "_-57"
 * @identifier _SafeStr_9388 = "_-X26"
 */
