package com.sulake.habbo.quest.dailytasks.tasks
{
   import _SafePkg_2992._SafeCls_4416;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.components._SafeCls_2254;
   import com.sulake.habbo.quest.dailytasks.DailyTasksController;
   import com.sulake.habbo.window.widgets._SafeCls_3194;
   
   public class DailyTaskRewardView implements _SafeCls_47
   {
      
      private var _SafeStr_6811:_SafeCls_4416;
      
      private var _SafeStr_4593:DailyTasksController;
      
      private var _window:_SafeCls_1828;
      
      private var _disposed:Boolean;
      
      public function DailyTaskRewardView(param1:_SafeCls_4416, param2:DailyTasksController)
      {
         super();
         _SafeStr_6811 = param1;
         _SafeStr_4593 = param2;
         _window = param2.view.rewardTemplate.clone() as _SafeCls_1828;
         initializeUI();
      }
      
      private function initializeUI() : void
      {
         rewardAmountBorder.visible = _SafeStr_6811.amount > 1;
         rewardAmountText.caption = "x" + String(reward.amount);
         (rewardDisplayWidget.widget as _SafeCls_3194).productInfo = new RewardDisplayWrapper(_SafeStr_6811);
         if(!rewardAmountBorder.visible)
         {
            rewardDisplayWidget.y = rewardDisplayWidget.parent.height / 2 - rewardDisplayWidget.height / 2;
         }
      }
      
      public function get reward() : _SafeCls_4416
      {
         return _SafeStr_6811;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _window.dispose();
         _window = null;
         _SafeStr_4593 = null;
         _SafeStr_6811 = null;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get window() : _SafeCls_1828
      {
         return _window;
      }
      
      public function get rewardDisplayWidget() : _SafeCls_2270
      {
         return _window.findChildByName("reward_display_widget") as _SafeCls_2270;
      }
      
      public function get rewardAmountBorder() : _SafeCls_2254
      {
         return _window.findChildByName("reward_amount_border") as _SafeCls_2254;
      }
      
      public function get rewardAmountText() : ITextWindow
      {
         return _window.findChildByName("reward_amount_text") as ITextWindow;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2254 = "_-cg"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_3194 = "_-12K"
 * @identifier _SafeCls_4416 = "_-Gt"
 * @identifier _SafePkg_2992 = "_-pM"
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_6811 = "_-L2F"
 */
