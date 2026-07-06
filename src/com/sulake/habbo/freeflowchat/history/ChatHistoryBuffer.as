package com.sulake.habbo.freeflowchat.history
{
   import _SafePkg_2008._SafeCls_2172;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.habbo.freeflowchat.HabboFreeFlowChat;
   import com.sulake.habbo.freeflowchat.data.ChatItem;
   import com.sulake.habbo.freeflowchat.history.visualization.entry._SafeCls_2418;
   
   public class ChatHistoryBuffer implements _SafeCls_47
   {
      
      private const MAX_CHAT_ITEMS:int = 1000;
      
      private var _SafeStr_4617:HabboFreeFlowChat;
      
      private var _entries:Vector.<_SafeCls_2418> = new Vector.<_SafeCls_2418>(0);
      
      public function ChatHistoryBuffer(param1:HabboFreeFlowChat)
      {
         super();
         _SafeStr_4617 = param1;
      }
      
      public function dispose() : void
      {
         _entries = null;
         _SafeStr_4617 = null;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_4617 == null;
      }
      
      public function insertChat(param1:ChatItem) : void
      {
         var _loc2_:_SafeCls_2418 = null;
         try
         {
            _loc2_ = _SafeStr_4617.chatBubbleFactory.getHistoryLineEntry(param1);
         }
         catch(e:Error)
         {
            if(e.errorID == 2015)
            {
               return;
            }
            throw e;
         }
         _entries.push(_loc2_);
         checkBufferOverflowAndSpliceTop(_loc2_);
         if(_SafeStr_4617.chatHistoryScrollView.isActive)
         {
            _SafeStr_4617.chatHistoryScrollView.addHistoryEntry(_entries[_entries.length - 1]);
         }
      }
      
      public function insertRoomChange(param1:_SafeCls_2172) : void
      {
         var _loc2_:_SafeCls_2418 = _SafeStr_4617.chatBubbleFactory.getHistoryRoomChangeEntry(param1);
         _entries.push(_loc2_);
         checkBufferOverflowAndSpliceTop(_loc2_);
      }
      
      private function checkBufferOverflowAndSpliceTop(param1:_SafeCls_2418) : void
      {
         if(_entries.length > 1000)
         {
            _SafeStr_4617.chatHistoryScrollView.scrollUpAndSpliceTopItem(param1.bitmap.height - param1.overlap.y - 8);
            _entries.splice(0,1);
         }
      }
      
      public function get entries() : Vector.<_SafeCls_2418>
      {
         return _entries;
      }
      
      public function get totalHeight() : int
      {
         var _loc2_:int = 0;
         for each(var _loc1_ in _entries)
         {
            _loc2_ += _loc1_.bitmap.height - _loc1_.overlap.y - 8;
         }
         return _loc2_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_2172 = "_-32y"
 * @identifier _SafeCls_2418 = "_-G1t"
 * @identifier _SafePkg_2008 = "_-G2K"
 * @identifier _SafeStr_4617 = "_-Q15"
 */
