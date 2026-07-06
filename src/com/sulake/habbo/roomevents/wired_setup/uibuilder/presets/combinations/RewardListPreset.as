package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.combinations
{
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.TextParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SimpleListViewPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.TextPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.WiredUIPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class RewardListPreset extends WiredUIPreset
   {
      
      private var _container:IItemListWindow;
      
      private var _SafeStr_6018:IItemListWindow;
      
      private var _SafeStr_6936:SimpleListViewPreset;
      
      private var _SafeStr_7068:TextPreset;
      
      private var _SafeStr_5365:Vector.<RewardRowPreset>;
      
      private var _displayedRewards:int;
      
      private var _maxRewards:int;
      
      private var _SafeStr_9691:Boolean = true;
      
      private var _expectedWidth:int = 0;
      
      public function RewardListPreset(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle, param4:int, param5:int)
      {
         var _loc8_:int = 0;
         var _loc9_:RewardRowPreset = null;
         super(param1,param2,param3);
         _maxRewards = param4;
         _container = param2.createLayout("vertical_list_view") as IItemListWindow;
         _container.spacing = param3.genericVerticalSpacing;
         var _loc6_:TextPreset = param2.createText("Badge?",new TextParam(0,false));
         var _loc7_:TextPreset = param2.createText("Product/Badge code",new TextParam(2,false));
         _SafeStr_7068 = param2.createText("Probability",new TextParam(0,false));
         _SafeStr_6936 = param2.createSimpleListView(false,[_loc6_,_loc7_,_SafeStr_7068]);
         _SafeStr_6018 = param2.createLayout("vertical_list_view") as IItemListWindow;
         _SafeStr_6018.spacing = param3.genericVerticalSpacing;
         _SafeStr_5365 = new Vector.<RewardRowPreset>();
         _loc8_ = 0;
         while(_loc8_ < _maxRewards)
         {
            _loc9_ = param2.createRewardRow();
            _SafeStr_5365.push(_loc9_);
            _loc8_++;
         }
         _container.addListItem(_SafeStr_6936.window);
         _container.addListItem(_SafeStr_6018);
         setDisplayedRewards(param5);
         _displayedRewards = param5;
      }
      
      public function setDisplayedRewards(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = Math.max(0,Math.min(_maxRewards,param1));
         if(_loc2_ == _displayedRewards)
         {
            return;
         }
         if(_loc2_ > _displayedRewards)
         {
            _loc3_ = _displayedRewards;
            while(_loc3_ < _loc2_)
            {
               _SafeStr_6018.addListItem(_SafeStr_5365[_loc3_].window);
               if(_expectedWidth > 0)
               {
                  _SafeStr_5365[_loc3_].resizeToWidth(_expectedWidth);
               }
               _loc3_++;
            }
         }
         else
         {
            _loc3_ = _displayedRewards - 1;
            while(_loc3_ >= _loc2_)
            {
               _SafeStr_6018.removeListItem(_SafeStr_5365[_loc3_].window);
               _loc3_--;
            }
         }
         _displayedRewards = _loc2_;
      }
      
      public function get displayedRewards() : int
      {
         return _displayedRewards;
      }
      
      public function getRow(param1:int) : RewardRowPreset
      {
         return _SafeStr_5365[param1];
      }
      
      public function setProbabilityEnabled(param1:Boolean) : void
      {
         if(_SafeStr_9691 == param1)
         {
            return;
         }
         _SafeStr_9691 = param1;
         _SafeStr_7068.disabled = !param1;
         for each(var _loc2_ in _SafeStr_5365)
         {
            _loc2_.setProbabilityVisible(param1);
         }
      }
      
      override public function resizeToWidth(param1:int) : void
      {
         var _loc2_:int = 0;
         super.resizeToWidth(param1);
         _expectedWidth = param1;
         _container.width = param1;
         _SafeStr_6936.resizeToWidth(param1);
         _SafeStr_6018.width = param1;
         _loc2_ = 0;
         while(_loc2_ < _displayedRewards)
         {
            _SafeStr_5365[_loc2_].resizeToWidth(param1);
            _loc2_++;
         }
      }
      
      override public function get window() : _SafeCls_1728
      {
         return _container;
      }
      
      override protected function get childPresets() : Array
      {
         var _loc1_:Array = [_SafeStr_6936];
         for each(var _loc2_ in _SafeStr_5365)
         {
            _loc1_.push(_loc2_);
         }
         return _loc1_;
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         super.dispose();
         _container.dispose();
         _container = null;
         _SafeStr_6936 = null;
         _SafeStr_6018 = null;
         _SafeStr_7068 = null;
         _SafeStr_5365 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeStr_5365 = "_-717"
 * @identifier _SafeStr_6018 = "_-J1B"
 * @identifier _SafeStr_6936 = "_-lw"
 * @identifier _SafeStr_7068 = "_-S1H"
 * @identifier _SafeStr_9691 = "_-Y"
 */
