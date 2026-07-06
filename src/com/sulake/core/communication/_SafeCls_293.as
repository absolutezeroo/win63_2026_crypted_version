package com.sulake.core.communication
{
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.core.communication.connection._SafeCls_1933;
   import com.sulake.core.communication.connection._SafeCls_74;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime._SafeCls_50;
   import com.sulake.core.runtime._SafeCls_64;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_293 extends _SafeCls_50 implements _SafeCls_292, _SafeCls_64
   {
      
      private var _SafeStr_6143:Array;
      
      public function _SafeCls_293(param1:_SafeCls_54, param2:uint = 0)
      {
         super(param1,param2);
         _SafeStr_6143 = [];
         registerUpdateReceiver(this,0);
      }
      
      override public function dispose() : void
      {
         removeUpdateReceiver(this);
         for each(var _loc1_ in _SafeStr_6143)
         {
            _loc1_.dispose();
         }
         _SafeStr_6143 = null;
         super.dispose();
      }
      
      public function createConnection(param1:_SafeCls_74 = null) : IConnection
      {
         var _loc2_:IConnection = new _SafeCls_1933(this,param1);
         _SafeStr_6143.push(_loc2_);
         return _loc2_;
      }
      
      public function update(param1:uint) : void
      {
         var _loc2_:int = 0;
         var _loc3_:IConnection = null;
         _loc2_ = 0;
         while(_loc2_ < _SafeStr_6143.length)
         {
            _loc3_ = _SafeStr_6143[_loc2_];
            _loc3_.processReceivedData();
            if(disposed)
            {
               return;
            }
            if(_loc3_.disposed)
            {
               _SafeStr_6143.splice(_loc2_,1);
            }
            else
            {
               _loc2_++;
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_50 = "_-d1G"
 * @identifier _SafeCls_54 = "_-J1S"
 * @identifier _SafeCls_64 = "_-n1m"
 * @identifier _SafeCls_74 = "_-sj"
 * @identifier _SafeCls_292 = "_-Ua"
 * @identifier _SafeCls_293 = "_-I1S"
 * @identifier _SafeCls_1933 = "_-P19"
 * @identifier _SafeStr_6143 = "_-VZ"
 */
