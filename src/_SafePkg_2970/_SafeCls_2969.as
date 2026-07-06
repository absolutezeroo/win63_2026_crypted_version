package _SafePkg_2970
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2969
   {
      
      private var _SafeStr_4778:int;
      
      private var _SafeStr_10005:int;
      
      private var _SafeStr_9575:Boolean;
      
      private var _SafeStr_6477:String;
      
      private var _SafeStr_6529:String;
      
      private var _description:String;
      
      private var _roomName:String;
      
      public function _SafeCls_2969(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_4778 = param1.readInteger();
         _SafeStr_10005 = param1.readInteger();
         _SafeStr_9575 = param1.readBoolean();
         switch(_SafeStr_4778)
         {
            case 0:
            case 2:
               _SafeStr_6477 = param1.readString();
               _SafeStr_6529 = param1.readString();
               return;
            case 1:
               _SafeStr_6477 = param1.readString();
               _SafeStr_6529 = param1.readString();
               _description = param1.readString();
               return;
            case 3:
               if(!isGuide)
               {
                  _SafeStr_6477 = param1.readString();
                  _SafeStr_6529 = param1.readString();
                  _roomName = param1.readString();
               }
               return;
            default:
               return;
         }
      }
      
      public function get type() : int
      {
         return _SafeStr_4778;
      }
      
      public function get secondsAgo() : int
      {
         return _SafeStr_10005;
      }
      
      public function get isGuide() : Boolean
      {
         return _SafeStr_9575;
      }
      
      public function get otherPartyName() : String
      {
         return _SafeStr_6477;
      }
      
      public function get otherPartyFigure() : String
      {
         return _SafeStr_6529;
      }
      
      public function get description() : String
      {
         return _description;
      }
      
      public function get roomName() : String
      {
         return _roomName;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2969 = "_-NJ"
 * @identifier _SafePkg_2970 = "_-d1j"
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_6477 = "_-r1K"
 * @identifier _SafeStr_6529 = "_-sP"
 * @identifier _SafeStr_9575 = "_-A15"
 * @identifier _SafeStr_10005 = "_-r1y"
 */
