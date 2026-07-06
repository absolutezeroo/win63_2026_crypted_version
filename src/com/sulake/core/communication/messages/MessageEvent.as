package com.sulake.core.communication.messages
{
   import com.sulake.core.communication.connection.IConnection;
   
   public class MessageEvent implements IMessageEvent
   {
      
      protected var _callback:Function;
      
      protected var _SafeStr_4568:IConnection;
      
      private var _SafeStr_7830:Class;
      
      protected var _SafeStr_4545:IMessageParser;
      
      public function MessageEvent(param1:Function, param2:Class)
      {
         super();
         _callback = param1;
         _SafeStr_7830 = param2;
      }
      
      public function dispose() : void
      {
         _callback = null;
         _SafeStr_7830 = null;
         _SafeStr_4568 = null;
         _SafeStr_4545 = null;
      }
      
      public function get callback() : Function
      {
         return _callback;
      }
      
      public function set connection(param1:IConnection) : void
      {
         _SafeStr_4568 = param1;
      }
      
      public function get connection() : IConnection
      {
         return _SafeStr_4568;
      }
      
      public function get parserClass() : Class
      {
         return _SafeStr_7830;
      }
      
      public function get parser() : IMessageParser
      {
         return _SafeStr_4545;
      }
      
      public function set parser(param1:IMessageParser) : void
      {
         _SafeStr_4545 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4545 = "_-F2O"
 * @identifier _SafeStr_4568 = "_-kQ"
 * @identifier _SafeStr_7830 = "_-W1Y"
 */
