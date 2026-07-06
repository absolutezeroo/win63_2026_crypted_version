package com.sulake.habbo.communication.messages.incoming.userdefinedroomevents
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents.wiredcontext.WiredContext;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2448
   {
      
      private var _SafeStr_9725:int;
      
      private var _SafeStr_7374:Array;
      
      private var _stuffIds2:Array;
      
      private var _SafeStr_4872:int;
      
      private var _SafeStr_6686:String;
      
      private var _intParams:Array;
      
      private var _SafeStr_7468:Array;
      
      private var _SafeStr_10018:int;
      
      private var _code:int;
      
      private var _furniSourceTypes:Array;
      
      private var _userSourceTypes:Array;
      
      private var _SafeStr_9335:Boolean;
      
      private var _SafeStr_8398:InputSourcesConf;
      
      private var _SafeStr_9933:Boolean;
      
      private var _SafeStr_9805:WiredContext;
      
      private var _SafeStr_8725:Array;
      
      public function _SafeCls_2448(param1:IMessageDataWrapper)
      {
         var _loc7_:int = 0;
         var _loc2_:int = 0;
         var _loc10_:int = 0;
         _SafeStr_7374 = [];
         _stuffIds2 = [];
         _intParams = [];
         _SafeStr_7468 = [];
         _furniSourceTypes = [];
         _userSourceTypes = [];
         _SafeStr_8725 = [];
         super();
         _SafeStr_9725 = param1.readInteger();
         var _loc9_:int = param1.readInteger();
         _loc7_ = 0;
         while(_loc7_ < _loc9_)
         {
            _loc2_ = param1.readInteger();
            _SafeStr_7374.push(_loc2_);
            _loc7_++;
         }
         var _loc3_:int = param1.readInteger();
         _loc7_ = 0;
         while(_loc7_ < _loc3_)
         {
            _loc10_ = param1.readInteger();
            _stuffIds2.push(_loc10_);
            _loc7_++;
         }
         _SafeStr_10018 = param1.readInteger();
         _SafeStr_4872 = param1.readInteger();
         _SafeStr_6686 = param1.readString();
         var _loc4_:int = param1.readInteger();
         _loc7_ = 0;
         while(_loc7_ < _loc4_)
         {
            _intParams.push(param1.readInteger());
            _loc7_++;
         }
         var _loc6_:int = param1.readInteger();
         _loc7_ = 0;
         while(_loc7_ < _loc6_)
         {
            _SafeStr_7468.push(param1.readString());
            _loc7_++;
         }
         var _loc5_:int = param1.readInteger();
         _loc7_ = 0;
         while(_loc7_ < _loc5_)
         {
            _furniSourceTypes.push(param1.readInteger());
            _loc7_++;
         }
         var _loc11_:int = param1.readInteger();
         _loc7_ = 0;
         while(_loc7_ < _loc11_)
         {
            _userSourceTypes.push(param1.readInteger());
            _loc7_++;
         }
         _code = param1.readInteger();
         readDefinitionSpecifics(param1);
         _SafeStr_9335 = param1.readBoolean();
         _SafeStr_8398 = new InputSourcesConf(param1);
         _SafeStr_9933 = param1.readBoolean();
         readTypeSpecifics(param1);
         _SafeStr_9805 = new WiredContext(param1);
         var _loc8_:int = param1.readInteger();
         _loc7_ = 0;
         while(_loc7_ < _loc8_)
         {
            _SafeStr_8725.push(param1.readInteger());
            _loc7_++;
         }
      }
      
      public function get furniLimit() : int
      {
         return _SafeStr_9725;
      }
      
      public function get stuffIds() : Array
      {
         return _SafeStr_7374;
      }
      
      public function set stuffIds(param1:Array) : void
      {
         _SafeStr_7374 = param1;
      }
      
      public function get stuffIds2() : Array
      {
         return _stuffIds2;
      }
      
      public function set stuffIds2(param1:Array) : void
      {
         _stuffIds2 = param1;
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function get stringParam() : String
      {
         return _SafeStr_6686;
      }
      
      public function set stringParam(param1:String) : void
      {
         _SafeStr_6686 = param1;
      }
      
      public function get intParams() : Array
      {
         return _intParams;
      }
      
      public function set intParams(param1:Array) : void
      {
         _intParams = param1;
      }
      
      public function get variableIds() : Array
      {
         return _SafeStr_7468;
      }
      
      public function set variableIds(param1:Array) : void
      {
         _SafeStr_7468 = param1;
      }
      
      public function get furniSourceTypes() : Array
      {
         return _furniSourceTypes;
      }
      
      public function set furniSourceTypes(param1:Array) : void
      {
         _furniSourceTypes = param1;
      }
      
      public function get userSourceTypes() : Array
      {
         return _userSourceTypes;
      }
      
      public function set userSourceTypes(param1:Array) : void
      {
         _userSourceTypes = param1;
      }
      
      public function get advancedMode() : Boolean
      {
         return _SafeStr_9335;
      }
      
      public function get inputSourcesConf() : InputSourcesConf
      {
         return _SafeStr_8398;
      }
      
      public function get code() : int
      {
         return _code;
      }
      
      public function get stuffTypeId() : int
      {
         return _SafeStr_10018;
      }
      
      public function getBoolean(param1:int) : Boolean
      {
         return _intParams[param1] == 1;
      }
      
      public function getString(param1:int = -1, param2:String = "\t") : String
      {
         if(param1 == -1)
         {
            return _SafeStr_6686;
         }
         var _loc3_:Array = _SafeStr_6686.split(param2);
         return _loc3_.length > param1 ? _loc3_[param1] : "";
      }
      
      public function getInt(param1:int) : int
      {
         return _intParams[param1];
      }
      
      public function get allowWallFurni() : Boolean
      {
         return _SafeStr_9933;
      }
      
      public function get wiredContext() : WiredContext
      {
         return _SafeStr_9805;
      }
      
      public function get defaultIntParams() : Array
      {
         return _SafeStr_8725;
      }
      
      protected function readDefinitionSpecifics(param1:IMessageDataWrapper) : void
      {
      }
      
      protected function readTypeSpecifics(param1:IMessageDataWrapper) : void
      {
      }
      
      public function get usingCustomInputSources() : Boolean
      {
         return _SafeStr_8398.isUsingAdvancedSettings(furniSourceTypes,userSourceTypes);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2448 = "_-Y2Z"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_6686 = "_-fZ"
 * @identifier _SafeStr_7374 = "_-j1u"
 * @identifier _SafeStr_7468 = "_-hv"
 * @identifier _SafeStr_8398 = "_-P8"
 * @identifier _SafeStr_8725 = "_-Rx"
 * @identifier _SafeStr_9335 = "_-CP"
 * @identifier _SafeStr_9725 = "_-m10"
 * @identifier _SafeStr_9805 = "_-T21"
 * @identifier _SafeStr_9933 = "_-b1Q"
 * @identifier _SafeStr_10018 = "_-Ma"
 */
