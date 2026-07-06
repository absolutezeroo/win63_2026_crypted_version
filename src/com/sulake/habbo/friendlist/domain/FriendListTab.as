package com.sulake.habbo.friendlist.domain
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.habbo.friendlist.HabboFriendList;
   import com.sulake.habbo.friendlist.ITabView;
   
   public class FriendListTab
   {
      
      private var _SafeStr_4872:int;
      
      private var _name:String;
      
      private var _footerName:String;
      
      private var _headerPicName:String;
      
      private var _SafeStr_6487:ITabView;
      
      private var _SafeStr_6831:Boolean;
      
      private var _selected:Boolean;
      
      private var _SafeStr_4550:_SafeCls_1828;
      
      public function FriendListTab(param1:HabboFriendList, param2:int, param3:ITabView, param4:String, param5:String, param6:String)
      {
         super();
         _SafeStr_4872 = param2;
         _name = param4;
         _SafeStr_6487 = param3;
         _footerName = param5;
         _headerPicName = param6;
         _SafeStr_6487.init(param1);
      }
      
      public function setSelected(param1:Boolean) : void
      {
         if(param1)
         {
            _SafeStr_6831 = false;
         }
         _selected = param1;
      }
      
      public function setNewMessageArrived(param1:Boolean) : void
      {
         if(selected)
         {
            _SafeStr_6831 = false;
         }
         else
         {
            _SafeStr_6831 = param1;
         }
      }
      
      public function get newMessageArrived() : Boolean
      {
         return _SafeStr_6831;
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get footerName() : String
      {
         return _footerName;
      }
      
      public function get headerPicName() : String
      {
         return _headerPicName;
      }
      
      public function get selected() : Boolean
      {
         return _selected;
      }
      
      public function get tabView() : ITabView
      {
         return _SafeStr_6487;
      }
      
      public function get view() : _SafeCls_1828
      {
         return _SafeStr_4550;
      }
      
      public function set view(param1:_SafeCls_1828) : void
      {
         _SafeStr_4550 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeStr_4550 = "_-X1r"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_6487 = "_-01g"
 * @identifier _SafeStr_6831 = "_-He"
 */
