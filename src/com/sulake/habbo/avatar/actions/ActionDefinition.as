package com.sulake.habbo.avatar.actions
{
   import com.sulake.core.utils._SafeCls_481;
   import flash.utils.Dictionary;
   
   public class ActionDefinition implements _SafeCls_3134
   {
      
      private var _SafeStr_4872:String;
      
      private var _SafeStr_4597:String;
      
      private var _SafeStr_7935:int;
      
      private var _SafeStr_7638:String;
      
      private var _SafeStr_6807:String;
      
      private var _SafeStr_7583:String;
      
      private var _SafeStr_5355:String;
      
      private var _isMain:Boolean = false;
      
      private var _isDefault:Boolean = false;
      
      private var _SafeStr_7660:Boolean = false;
      
      private var _SafeStr_8147:Boolean = false;
      
      private var _SafeStr_6843:Array = [];
      
      private var _SafeStr_7055:Boolean;
      
      private var _SafeStr_5318:_SafeCls_481;
      
      private var _types:Dictionary = new Dictionary();
      
      private var _params:Dictionary = new Dictionary();
      
      private var _SafeStr_7783:String = "";
      
      public function ActionDefinition(param1:XML = null)
      {
         super();
         if(param1 != null)
         {
            createFromXml(param1);
         }
      }
      
      private function createFromXml(param1:XML) : void
      {
         var _loc6_:String = null;
         var _loc7_:String = null;
         var _loc4_:String = null;
         _SafeStr_4872 = String(param1.@id);
         _SafeStr_4597 = String(param1.@state);
         _SafeStr_7935 = parseInt(param1.@precedence);
         _SafeStr_7638 = String(param1.@activepartset);
         _SafeStr_6807 = String(param1.@assetpartdefinition);
         _SafeStr_7583 = String(param1.@lay);
         _SafeStr_5355 = String(param1.@geometrytype);
         _isMain = Boolean(parseInt(param1.@main));
         _isDefault = Boolean(parseInt(param1.@isdefault));
         _SafeStr_7660 = Boolean(parseInt(param1.@animation));
         _SafeStr_8147 = param1.@startfromframezero == "true";
         _SafeStr_7055 = param1.@preventheadturn == "true";
         var _loc3_:String = String(param1.@prevents);
         if(_loc3_ != "")
         {
            _SafeStr_6843 = _loc3_.split(",");
         }
         for each(var _loc2_ in param1.param)
         {
            _loc6_ = String(_loc2_.@id);
            _loc7_ = String(_loc2_.@value);
            if(_loc6_ == "default")
            {
               _SafeStr_7783 = _loc7_;
            }
            else
            {
               _params[_loc6_] = _loc7_;
            }
         }
         for each(var _loc5_ in param1.type)
         {
            _loc4_ = String(_loc5_.@id);
            _types[_loc4_] = new ActionType(_loc5_);
         }
      }
      
      public function setOffsets(param1:String, param2:int, param3:Array) : void
      {
         if(_SafeStr_5318 == null)
         {
            _SafeStr_5318 = new _SafeCls_481();
         }
         if(_SafeStr_5318.getValue(param1) == null)
         {
            _SafeStr_5318.add(param1,new _SafeCls_481());
         }
         var _loc4_:_SafeCls_481 = _SafeStr_5318.getValue(param1);
         _loc4_.add(param2,param3);
      }
      
      public function getOffsets(param1:String, param2:int) : Array
      {
         if(_SafeStr_5318 == null)
         {
            return null;
         }
         var _loc3_:_SafeCls_481 = _SafeStr_5318.getValue(param1) as _SafeCls_481;
         if(_loc3_ == null)
         {
            return null;
         }
         return _loc3_.getValue(param2) as Array;
      }
      
      public function getParameterValue(param1:String) : String
      {
         if(param1 == "")
         {
            return "";
         }
         var _loc2_:String = _params[param1];
         if(_loc2_ == null)
         {
            _loc2_ = _SafeStr_7783;
         }
         return _loc2_;
      }
      
      private function getTypePrevents(param1:String) : Array
      {
         if(param1 == "")
         {
            return [];
         }
         var _loc2_:ActionType = _types[param1];
         if(_loc2_ != null)
         {
            return _loc2_.prevents;
         }
         return [];
      }
      
      public function toString() : String
      {
         return "[ActionDefinition]\nid:           " + id + "\n" + "state:        " + state + "\n" + "main:         " + isMain + "\n" + "default:      " + isDefault + "\n" + "geometry:     " + state + "\n" + "precedence:   " + precedence + "\n" + "activepartset:" + activePartSet + "\n" + "activepartdef:" + assetPartDefinition + "";
      }
      
      public function get id() : String
      {
         return _SafeStr_4872;
      }
      
      public function get state() : String
      {
         return _SafeStr_4597;
      }
      
      public function get precedence() : int
      {
         return _SafeStr_7935;
      }
      
      public function get activePartSet() : String
      {
         return _SafeStr_7638;
      }
      
      public function get isMain() : Boolean
      {
         return _isMain;
      }
      
      public function get isDefault() : Boolean
      {
         return _isDefault;
      }
      
      public function get assetPartDefinition() : String
      {
         return _SafeStr_6807;
      }
      
      public function get lay() : String
      {
         return _SafeStr_7583;
      }
      
      public function get geometryType() : String
      {
         return _SafeStr_5355;
      }
      
      public function get isAnimation() : Boolean
      {
         return _SafeStr_7660;
      }
      
      public function getPrevents(param1:String = "") : Array
      {
         return _SafeStr_6843.concat(getTypePrevents(param1));
      }
      
      public function getPreventHeadTurn(param1:String = "") : Boolean
      {
         if(param1 == "")
         {
            return _SafeStr_7055;
         }
         var _loc2_:ActionType = _types[param1];
         if(_loc2_ != null)
         {
            return _loc2_.preventHeadTurn;
         }
         return _SafeStr_7055;
      }
      
      public function isAnimated(param1:String) : Boolean
      {
         if(param1 == "")
         {
            return true;
         }
         var _loc2_:ActionType = _types[param1];
         if(_loc2_ != null)
         {
            return _loc2_.isAnimated;
         }
         return true;
      }
      
      public function get startFromFrameZero() : Boolean
      {
         return _SafeStr_8147;
      }
      
      public function get params() : Dictionary
      {
         return _params;
      }
      
      public function setGeometryType(param1:String) : void
      {
         _SafeStr_5355 = param1;
      }
      
      public function setState(param1:String) : void
      {
         _SafeStr_4597 = param1;
      }
      
      public function setAssetPartDefinition(param1:String) : void
      {
         _SafeStr_6807 = param1;
      }
      
      public function copy() : ActionDefinition
      {
         var _loc1_:ActionDefinition = new ActionDefinition();
         _loc1_._SafeStr_4872 = _SafeStr_4872;
         _loc1_._SafeStr_4597 = _SafeStr_4597;
         _loc1_._SafeStr_7935 = _SafeStr_7935;
         _loc1_._SafeStr_7638 = _SafeStr_7638;
         _loc1_._SafeStr_6807 = _SafeStr_6807;
         _loc1_._SafeStr_7583 = _SafeStr_7583;
         _loc1_._SafeStr_5355 = _SafeStr_5355;
         _loc1_._isMain = _isMain;
         _loc1_._isDefault = _isDefault;
         _loc1_._SafeStr_7660 = _SafeStr_7660;
         _loc1_._SafeStr_8147 = _SafeStr_8147;
         _loc1_._SafeStr_6843 = _SafeStr_6843;
         _loc1_._SafeStr_7055 = _SafeStr_7055;
         _loc1_._SafeStr_5318 = _SafeStr_5318;
         _loc1_._types = _types;
         _loc1_._params = _params;
         _loc1_._SafeStr_7783 = _SafeStr_7783;
         return _loc1_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_3134 = "_-Z12"
 * @identifier _SafeStr_4597 = "_-F12"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_5318 = "_-Ar"
 * @identifier _SafeStr_5355 = "_-1v"
 * @identifier _SafeStr_6807 = "_-928"
 * @identifier _SafeStr_6843 = "_-e1B"
 * @identifier _SafeStr_7055 = "_-f1x"
 * @identifier _SafeStr_7583 = "_-G21"
 * @identifier _SafeStr_7638 = "_-A2w"
 * @identifier _SafeStr_7660 = "_-W2z"
 * @identifier _SafeStr_7783 = "_-b2"
 * @identifier _SafeStr_7935 = "_-Q19"
 * @identifier _SafeStr_8147 = "_-V2j"
 */
