package com.sulake.habbo.communication.messages.parser.landingview
{
   import _SafePkg_2963._SafeCls_4481;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4009 implements IMessageParser
   {
      
      private var _articles:Array;
      
      public function _SafeCls_4009()
      {
         super();
      }
      
      public function get articles() : Array
      {
         return _articles;
      }
      
      public function flush() : Boolean
      {
         _articles = [];
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _articles.push(new _SafeCls_4481(param1));
            _loc3_++;
         }
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4009 = "_-x11"
 * @identifier _SafeCls_4481 = "_-fy"
 * @identifier _SafePkg_2963 = "_-W1l"
 */
