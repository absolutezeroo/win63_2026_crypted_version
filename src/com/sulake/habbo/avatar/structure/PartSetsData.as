package com.sulake.habbo.avatar.structure
{
   import com.sulake.habbo.avatar.actions.ActionDefinition;
   import com.sulake.habbo.avatar.actions._SafeCls_3134;
   import com.sulake.habbo.avatar.structure.parts.*;
   import flash.utils.Dictionary;
   
   public class PartSetsData implements IStructureData
   {
      
      private var _SafeStr_4939:Dictionary;
      
      private var _SafeStr_6655:Dictionary;
      
      public function PartSetsData()
      {
         super();
         _SafeStr_4939 = new Dictionary();
         _SafeStr_6655 = new Dictionary();
      }
      
      public function parse(param1:XML) : Boolean
      {
         if(param1 == null)
         {
            return false;
         }
         for each(var _loc3_ in param1.partSet[0].part)
         {
            _SafeStr_4939[String(_loc3_["set-type"])] = new PartDefinition(_loc3_);
         }
         for each(var _loc2_ in param1.activePartSet)
         {
            _SafeStr_6655[String(_loc2_.@id)] = new ActivePartSet(_loc2_);
         }
         return true;
      }
      
      public function appendXML(param1:XML) : Boolean
      {
         if(param1 == null)
         {
            return false;
         }
         for each(var _loc3_ in param1.partSet[0].part)
         {
            _SafeStr_4939[String(_loc3_["set-type"])] = new PartDefinition(_loc3_);
         }
         for each(var _loc2_ in param1.activePartSet)
         {
            _SafeStr_6655[String(_loc2_.@id)] = new ActivePartSet(_loc2_);
         }
         return false;
      }
      
      public function getActiveParts(param1:_SafeCls_3134) : Array
      {
         var _loc2_:ActivePartSet = _SafeStr_6655[param1.activePartSet];
         if(_loc2_ != null)
         {
            return _loc2_.parts;
         }
         return [];
      }
      
      public function getPartDefinition(param1:String) : PartDefinition
      {
         return _SafeStr_4939[param1] as PartDefinition;
      }
      
      public function addPartDefinition(param1:XML) : PartDefinition
      {
         var _loc2_:String = String(param1["set-type"]);
         if(_SafeStr_4939[_loc2_] == null)
         {
            _SafeStr_4939[_loc2_] = new PartDefinition(param1);
         }
         return _SafeStr_4939[_loc2_];
      }
      
      public function get parts() : Dictionary
      {
         return _SafeStr_4939;
      }
      
      public function get activePartSets() : Dictionary
      {
         return _SafeStr_6655;
      }
      
      public function getActivePartSet(param1:ActionDefinition) : ActivePartSet
      {
         return _SafeStr_6655[param1.activePartSet] as ActivePartSet;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3134 = "_-Z12"
 * @identifier _SafeStr_4939 = "_-G1r"
 * @identifier _SafeStr_6655 = "_-S1o"
 */
