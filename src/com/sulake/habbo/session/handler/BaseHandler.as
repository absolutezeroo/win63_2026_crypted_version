package com.sulake.habbo.session.handler
{
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.habbo.session.IRoomHandlerListener;
   
   public class BaseHandler implements _SafeCls_47
   {
      
      private var _SafeStr_4568:IConnection;
      
      private var _SafeStr_4791:IRoomHandlerListener;
      
      private var _disposed:Boolean = false;
      
      public var _SafeStr_4591:int;
      
      public function BaseHandler(param1:IConnection, param2:IRoomHandlerListener)
      {
         super();
         _SafeStr_4568 = param1;
         _SafeStr_4791 = param2;
      }
      
      public function dispose() : void
      {
         _SafeStr_4568 = null;
         _SafeStr_4791 = null;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get connection() : IConnection
      {
         return _SafeStr_4568;
      }
      
      public function get listener() : IRoomHandlerListener
      {
         return _SafeStr_4791;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeStr_4568 = "_-kQ"
 * @identifier _SafeStr_4591 = "_-Ce"
 * @identifier _SafeStr_4791 = "_-E21"
 */
