package com.sulake.habbo.moderation
{
   import _SafePkg_2231._SafeCls_3400;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.events._SafeCls_1884;
   
   public class UserInfoFrameCtrl implements _SafeCls_47, ITrackedWindow
   {
      
      private var _main:ModerationManager;
      
      private var _SafeStr_5971:int;
      
      private var _frame:_SafeCls_2110;
      
      private var _disposed:Boolean;
      
      private var _SafeStr_6616:UserInfoCtrl;
      
      private var _SafeStr_7643:_SafeCls_3400;
      
      public function UserInfoFrameCtrl(param1:ModerationManager, param2:int, param3:_SafeCls_3400 = null)
      {
         super();
         _main = param1;
         _SafeStr_5971 = param2;
         _SafeStr_7643 = param3;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function show() : void
      {
         _frame = _SafeCls_2110(_main.getXmlWindow("user_info_frame"));
         _frame.caption = "User Info";
         var _loc1_:_SafeCls_1728 = _frame.findChildByTag("close");
         _loc1_.procedure = onClose;
         _SafeStr_6616 = new UserInfoCtrl(_frame,_main,_SafeStr_7643,null,true);
         _SafeStr_6616.load(_frame.content,_SafeStr_5971);
         _frame.visible = true;
      }
      
      public function getType() : int
      {
         return 1;
      }
      
      public function getId() : String
      {
         return "" + _SafeStr_5971;
      }
      
      public function getFrame() : _SafeCls_2110
      {
         return _frame;
      }
      
      private function onClose(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         dispose();
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         if(_frame != null)
         {
            _frame.destroy();
            _frame = null;
         }
         if(_SafeStr_6616 != null)
         {
            _SafeStr_6616.dispose();
            _SafeStr_6616 = null;
         }
         _SafeStr_7643 = null;
         _main = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeCls_3400 = "_-71T"
 * @identifier _SafePkg_2231 = "_-O1y"
 * @identifier _SafeStr_5971 = "_-E11"
 * @identifier _SafeStr_6616 = "_-ux"
 * @identifier _SafeStr_7643 = "_-Y15"
 */
