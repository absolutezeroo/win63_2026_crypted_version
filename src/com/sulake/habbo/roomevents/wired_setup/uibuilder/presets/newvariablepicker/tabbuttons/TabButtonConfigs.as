package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.newvariablepicker.tabbuttons
{
   import _SafePkg_3851.WiredVariable;
   import _SafePkg_3851._SafeCls_4123;
   import com.sulake.habbo.roomevents.Util;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.newvariablepicker.NewVariablePicker;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.newvariablepicker.overview.VariableNode;
   
   public class TabButtonConfigs
   {
      
      public static var ALL_TAB_ID:int = 0;
      
      public static var RECENT_TAB_ID:int = 1;
      
      public static var USER_CREATED_TAB_ID:int = 2;
      
      public static var _SafeStr_10216:int = 3;
      
      public static var INTERNAL_TAB_ID:int = 4;
      
      public static var _SafeStr_8853:int = 5;
      
      private var _SafeStr_5617:NewVariablePicker;
      
      private var _SafeStr_6749:Vector.<TabButtonConfig>;
      
      public function TabButtonConfigs(param1:NewVariablePicker)
      {
         super();
         _SafeStr_5617 = param1;
         _SafeStr_6749 = Vector.<TabButtonConfig>([new TabButtonConfig(ALL_TAB_ID,"var_picker_all","wiredfurni.variable_picker.tab.all",allFilter),new TabButtonConfig(RECENT_TAB_ID,"var_picker_recent","wiredfurni.variable_picker.tab.recent",recentFilter),new TabButtonConfig(USER_CREATED_TAB_ID,"var_picker_usermade","wiredfurni.variable_picker.tab.user_created",userCreatedFilter),new TabButtonConfig(_SafeStr_10216,"var_picker_smart","wiredfurni.variable_picker.tab.dynamic",dynamicFilter),new TabButtonConfig(INTERNAL_TAB_ID,"var_picker_internal","wiredfurni.variable_picker.tab.internal",internalFilter),new TabButtonConfig(_SafeStr_8853,"var_picker_search","wiredfurni.variable_picker.tab.search",searchFilter)]);
      }
      
      public function get tabButtons() : Vector.<TabButtonConfig>
      {
         return _SafeStr_6749;
      }
      
      private function nodesFromVector(param1:Vector.<WiredVariable>, param2:Boolean = false) : VariableNode
      {
         var _loc11_:Array = null;
         var _loc9_:VariableNode = null;
         var _loc10_:int = 0;
         var _loc5_:String = null;
         var _loc4_:Boolean = false;
         var _loc6_:VariableNode = null;
         var _loc7_:VariableNode = new VariableNode(null,null);
         for each(var _loc8_ in param1)
         {
            _loc11_ = Util.splitName(_loc8_);
            _loc9_ = _loc7_;
            _loc10_ = 0;
            while(_loc10_ < _loc11_.length)
            {
               _loc5_ = _loc11_[_loc10_];
               _loc4_ = _loc10_ == _loc11_.length - 1;
               _loc6_ = _loc9_.getChildNodeByName(_loc5_);
               if(_loc6_ == null)
               {
                  _loc6_ = new VariableNode(_loc4_ ? _loc8_ : null,_loc5_);
                  _loc9_.addChildNode(_loc6_);
               }
               _loc9_ = _loc6_;
               _loc10_ += 1;
            }
         }
         if(param2)
         {
            for each(var _loc3_ in _loc7_.children)
            {
               _loc3_.flatten(true);
            }
         }
         return _loc7_;
      }
      
      private function allFilter() : VariableNode
      {
         return nodesFromVector(_SafeStr_5617.filteredVariables);
      }
      
      private function recentFilter() : VariableNode
      {
         var _loc3_:WiredVariable = null;
         var _loc1_:Vector.<WiredVariable> = new Vector.<WiredVariable>();
         var _loc2_:Vector.<String> = _SafeStr_5617.roomEvents.variablePickerHelper.getHistory(_SafeStr_5617.variableTarget);
         for each(var _loc4_ in _loc2_)
         {
            _loc3_ = _SafeStr_5617.filteredVariableById(_loc4_);
            if(_loc3_ != null)
            {
               _loc1_.push(_loc3_);
            }
         }
         return nodesFromVector(_loc1_,true);
      }
      
      private function userCreatedFilter() : VariableNode
      {
         var _loc1_:Vector.<WiredVariable> = new Vector.<WiredVariable>();
         for each(var _loc2_ in _SafeStr_5617.filteredVariables)
         {
            if(_loc2_.variableType == _SafeCls_4123._SafeStr_9747 || _loc2_.variableType == _SafeCls_4123._SafeStr_10293)
            {
               _loc1_.push(_loc2_);
            }
         }
         return nodesFromVector(_loc1_);
      }
      
      private function dynamicFilter() : VariableNode
      {
         var _loc1_:Vector.<WiredVariable> = new Vector.<WiredVariable>();
         for each(var _loc2_ in _SafeStr_5617.filteredVariables)
         {
            if(_loc2_.variableType == _SafeCls_4123._SafeStr_9781)
            {
               _loc1_.push(_loc2_);
            }
         }
         return nodesFromVector(_loc1_);
      }
      
      private function internalFilter() : VariableNode
      {
         var _loc1_:Vector.<WiredVariable> = new Vector.<WiredVariable>();
         for each(var _loc2_ in _SafeStr_5617.filteredVariables)
         {
            if(_loc2_.variableType == _SafeCls_4123.INTERNAL)
            {
               _loc1_.push(_loc2_);
            }
         }
         return nodesFromVector(_loc1_);
      }
      
      private function searchFilter() : VariableNode
      {
         var _loc5_:Boolean = false;
         var _loc3_:String = _SafeStr_5617.inputField.text;
         if(_loc3_.length == "")
         {
            return nodesFromVector(new Vector.<WiredVariable>());
         }
         var _loc2_:Array = _loc3_.split(" ");
         var _loc1_:Vector.<WiredVariable> = new Vector.<WiredVariable>();
         for each(var _loc4_ in _SafeStr_5617.filteredVariables)
         {
            _loc5_ = true;
            for each(var _loc6_ in _loc2_)
            {
               if(_loc4_.variableName.toLowerCase().indexOf(_loc6_.toLowerCase()) == -1)
               {
                  _loc5_ = false;
                  break;
               }
            }
            if(_loc5_)
            {
               _loc1_.push(_loc4_);
            }
         }
         return nodesFromVector(_loc1_,true);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4123 = "_-h1g"
 * @identifier _SafePkg_3851 = "_-Z2f"
 * @identifier _SafeStr_5617 = "_-R2E"
 * @identifier _SafeStr_6749 = "_-Ij"
 * @identifier _SafeStr_8853 = "_-oG"
 * @identifier _SafeStr_9747 = "_-U1k"
 * @identifier _SafeStr_9781 = "_-p1p"
 * @identifier _SafeStr_10216 = "_-v0"
 * @identifier _SafeStr_10293 = "_-lh"
 */
