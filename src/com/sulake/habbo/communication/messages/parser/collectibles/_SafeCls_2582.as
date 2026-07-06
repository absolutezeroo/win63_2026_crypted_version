package com.sulake.habbo.communication.messages.parser.collectibles
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2582
   {
      
      protected var _SafeStr_8929:int;
      
      protected var _SafeStr_9134:String;
      
      protected var _SafeStr_5404:int;
      
      protected var _petFigureString:String;
      
      protected var _SafeStr_7554:Vector.<int>;
      
      protected var _productCode:String;
      
      protected var _SafeStr_7896:String;
      
      public function _SafeCls_2582(param1:IMessageDataWrapper)
      {
         var _loc2_:int = 0;
         super();
         _SafeStr_8929 = param1.readShort();
         _SafeStr_9134 = param1.readString();
         _SafeStr_5404 = param1.readInteger();
         readAdditionalParams(param1);
         _petFigureString = param1.readString();
         _SafeStr_7554 = new Vector.<int>();
         var _loc3_:int = param1.readInteger();
         _loc2_ = 0;
         while(_loc2_ < _loc3_)
         {
            _SafeStr_7554.push(param1.readInteger());
            _loc2_++;
         }
         _productCode = param1.readString();
         _SafeStr_7896 = param1.readString();
      }
      
      public function readAdditionalParams(param1:IMessageDataWrapper) : void
      {
      }
      
      public function get productTypeId() : int
      {
         return _SafeStr_8929;
      }
      
      public function get itemTypeId() : String
      {
         return _SafeStr_9134;
      }
      
      public function get score() : int
      {
         return _SafeStr_5404;
      }
      
      public function get petFigureString() : String
      {
         return _petFigureString;
      }
      
      public function get figureSetIds() : Vector.<int>
      {
         return _SafeStr_7554;
      }
      
      public function get productCode() : String
      {
         return _productCode;
      }
      
      public function get rarity() : String
      {
         return _SafeStr_7896;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2582 = "_-82s"
 * @identifier _SafeStr_5404 = "_-vv"
 * @identifier _SafeStr_7554 = "_-Y16"
 * @identifier _SafeStr_7896 = "_-xL"
 * @identifier _SafeStr_8929 = "_-W7"
 * @identifier _SafeStr_9134 = "_-T13"
 */
