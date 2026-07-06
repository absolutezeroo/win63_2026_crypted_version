package _SafePkg_1927
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1926 implements IMessageParser
   {
      
      private var _traxVolume:int;
      
      private var _furniVolume:int;
      
      private var _uiVolume:int;
      
      private var _SafeStr_8249:Boolean;
      
      private var _SafeStr_7840:Boolean;
      
      private var _SafeStr_5274:int;
      
      private var _SafeStr_6521:int;
      
      private var _SafeStr_7790:Boolean;
      
      private var _SafeStr_7904:Boolean;
      
      private var _playTestMode:Boolean;
      
      private var _SafeStr_7751:Boolean;
      
      private var _SafeStr_8158:Boolean;
      
      private var _SafeStr_6716:String;
      
      private var _SafeStr_6933:int;
      
      private var _chatMode:int;
      
      private var _chatBubbleWidth:int;
      
      private var _SafeStr_5869:int;
      
      public function _SafeCls_1926()
      {
         super();
      }
      
      public function get traxVolume() : int
      {
         return _traxVolume;
      }
      
      public function get furniVolume() : int
      {
         return _furniVolume;
      }
      
      public function get uiVolume() : int
      {
         return _uiVolume;
      }
      
      public function get roomInvitesIgnored() : Boolean
      {
         return _SafeStr_8249;
      }
      
      public function get roomCameraFollowDisabled() : Boolean
      {
         return _SafeStr_7840;
      }
      
      public function get uiFlags() : int
      {
         return _SafeStr_5274;
      }
      
      public function get preferedChatStyle() : int
      {
         return _SafeStr_6521;
      }
      
      public function get wiredMenuButton() : Boolean
      {
         return _SafeStr_7790;
      }
      
      public function get wiredInspectButton() : Boolean
      {
         return _SafeStr_7904;
      }
      
      public function get playTestMode() : Boolean
      {
         return _playTestMode;
      }
      
      public function get wiredWhisperDisabled() : Boolean
      {
         return _SafeStr_7751;
      }
      
      public function get showAllNotifications() : Boolean
      {
         return _SafeStr_8158;
      }
      
      public function get wiredUiStyle() : String
      {
         return _SafeStr_6716;
      }
      
      public function get chatSizePreference() : int
      {
         return _SafeStr_6933;
      }
      
      public function get chatMode() : int
      {
         return _chatMode;
      }
      
      public function get chatBubbleWidth() : int
      {
         return _chatBubbleWidth;
      }
      
      public function get chatScrollSpeed() : int
      {
         return _SafeStr_5869;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7840 = false;
         _SafeStr_5274 = 0;
         _SafeStr_6521 = 0;
         _SafeStr_7790 = false;
         _SafeStr_7904 = false;
         _playTestMode = false;
         _SafeStr_7751 = false;
         _SafeStr_8158 = false;
         _SafeStr_6716 = "";
         _SafeStr_6933 = 0;
         _chatMode = 0;
         _chatBubbleWidth = 1;
         _SafeStr_5869 = 1;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _uiVolume = param1.readInteger();
         _furniVolume = param1.readInteger();
         _traxVolume = param1.readInteger();
         param1.readBoolean();
         _SafeStr_8249 = param1.readBoolean();
         _SafeStr_7840 = param1.readBoolean();
         _SafeStr_5274 = param1.readInteger();
         _SafeStr_6521 = param1.readInteger();
         _SafeStr_7790 = param1.readBoolean();
         _SafeStr_7904 = param1.readBoolean();
         _playTestMode = param1.readBoolean();
         param1.readInteger();
         _SafeStr_7751 = param1.readBoolean();
         if(param1.bytesAvailable > 0)
         {
            _SafeStr_8158 = param1.readBoolean();
         }
         if(param1.bytesAvailable > 0)
         {
            _SafeStr_6716 = param1.readString();
         }
         else
         {
            _SafeStr_6716 = "";
         }
         if(param1.bytesAvailable > 0)
         {
            _SafeStr_6933 = param1.readInteger();
         }
         else
         {
            _SafeStr_6933 = 0;
         }
         if(param1.bytesAvailable > 0)
         {
            _chatMode = param1.readInteger();
         }
         else
         {
            _chatMode = 0;
         }
         if(param1.bytesAvailable > 0)
         {
            _chatBubbleWidth = param1.readInteger();
         }
         else
         {
            _chatBubbleWidth = 1;
         }
         if(param1.bytesAvailable > 0)
         {
            _SafeStr_5869 = param1.readInteger();
         }
         else
         {
            _SafeStr_5869 = 1;
         }
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1926 = "_-Wi"
 * @identifier _SafePkg_1927 = "_-w1C"
 * @identifier _SafeStr_5274 = "_-i1g"
 * @identifier _SafeStr_5869 = "_-51u"
 * @identifier _SafeStr_6521 = "_-wh"
 * @identifier _SafeStr_6716 = "_-s1I"
 * @identifier _SafeStr_6933 = "_-p1e"
 * @identifier _SafeStr_7751 = "_-VU"
 * @identifier _SafeStr_7790 = "_-bZ"
 * @identifier _SafeStr_7840 = "_-71s"
 * @identifier _SafeStr_7904 = "_-62j"
 * @identifier _SafeStr_8158 = "_-W2g"
 * @identifier _SafeStr_8249 = "_-iu"
 */
