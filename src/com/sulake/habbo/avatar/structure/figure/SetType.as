package com.sulake.habbo.avatar.structure.figure
{
   import com.sulake.core.utils._SafeCls_481;
   import flash.utils.Dictionary;
   
   public class SetType implements ISetType
   {
      
      private var _SafeStr_5279:_SafeCls_481;
      
      private var _SafeStr_4778:String;
      
      private var _SafeStr_9966:int;
      
      private var _SafeStr_5656:Dictionary;
      
      public function SetType(param1:XML)
      {
         super();
         _SafeStr_4778 = String(param1.@type);
         _SafeStr_9966 = parseInt(param1.@paletteid);
         _SafeStr_5656 = new Dictionary();
         _SafeStr_5656["F"] = [];
         _SafeStr_5656["M"] = [];
         _SafeStr_5656["F"][0] = Boolean(parseInt(param1.@mand_f_0));
         _SafeStr_5656["F"][1] = Boolean(parseInt(param1.@mand_f_1));
         _SafeStr_5656["M"][0] = Boolean(parseInt(param1.@mand_m_0));
         _SafeStr_5656["M"][1] = Boolean(parseInt(param1.@mand_m_1));
         _SafeStr_5279 = new _SafeCls_481();
         append(param1);
      }
      
      public function dispose() : void
      {
         for each(var _loc1_ in _SafeStr_5279.getValues())
         {
            _loc1_.dispose();
         }
         _SafeStr_5279.dispose();
         _SafeStr_5279 = null;
      }
      
      public function cleanUp(param1:XML) : void
      {
         var _loc3_:String = null;
         var _loc2_:FigurePartSet = null;
         for each(var _loc4_ in param1["set"])
         {
            _loc3_ = String(_loc4_.@id);
            _loc2_ = _SafeStr_5279.getValue(_loc3_);
            if(_loc2_ != null)
            {
               _loc2_.dispose();
               _SafeStr_5279.remove(_loc3_);
            }
         }
      }
      
      public function append(param1:XML) : void
      {
         for each(var _loc2_ in param1["set"])
         {
            _SafeStr_5279.add(String(_loc2_.@id),new FigurePartSet(_loc2_,_SafeStr_4778));
         }
      }
      
      public function getDefaultPartSet(param1:String) : _SafeCls_1839
      {
         var _loc4_:int = 0;
         var _loc2_:_SafeCls_1839 = null;
         var _loc3_:Array = _SafeStr_5279.getKeys();
         _loc4_ = _loc3_.length - 1;
         while(_loc4_ >= 0)
         {
            _loc2_ = _SafeStr_5279.getValue(_loc3_[_loc4_]);
            if(_loc2_ && _loc2_.clubLevel == 0 && (_loc2_.gender == param1 || _loc2_.gender == "U"))
            {
               return _loc2_;
            }
            _loc4_--;
         }
         return null;
      }
      
      public function getPartSet(param1:int) : _SafeCls_1839
      {
         return _SafeStr_5279.getValue(String(param1));
      }
      
      public function get type() : String
      {
         return _SafeStr_4778;
      }
      
      public function get paletteID() : int
      {
         return _SafeStr_9966;
      }
      
      public function isMandatory(param1:String, param2:int) : Boolean
      {
         if(param1 == null || param1.length == 0)
         {
            return false;
         }
         var _loc4_:String = param1.toUpperCase();
         var _loc3_:Array = _SafeStr_5656[_loc4_] as Array;
         if(_loc3_ == null)
         {
            return false;
         }
         return _loc3_[Math.min(param2,1)];
      }
      
      public function optionalFromClubLevel(param1:String) : int
      {
         if(param1 == null || param1.length == 0)
         {
            return -1;
         }
         var _loc2_:Array = _SafeStr_5656[param1.toUpperCase()];
         if(_loc2_ == null)
         {
            return -1;
         }
         return _loc2_.indexOf(false);
      }
      
      public function get partSets() : _SafeCls_481
      {
         return _SafeStr_5279;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1839 = "_-Y2Y"
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_5279 = "_-U2b"
 * @identifier _SafeStr_5656 = "_-R2n"
 * @identifier _SafeStr_9966 = "_-010"
 */
