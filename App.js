import React, { useEffect } from 'react';
import { Button, NativeModules, View } from 'react-native';
import SmartechReact from 'smartech-base-react-native';


const { NativeNavigator } = NativeModules;

export default function App() {

  useEffect(() => {
    SmartechReact.login("9998888989")

    const payloadData = {
      name: "Galaxy",
      description: "20gram bars",
      payload_id: "1",
      event_id: 21
    };

    // Track the event using Smartech SDK
     SmartechReact.trackEvent("PageBrowse_JS_Screen", payloadData);
    console.log("Smartech JS event triggered");
  }, []); // Empty dependency array ensures this runs only once on mount

  return (
    <View style={{ flex: 1, justifyContent: 'center', alignItems: 'center' }}>
      <Button
        title="Go to Native Screen"
        onPress={() => NativeNavigator.navigateToNativeScreen()}
      />
    </View>
  );
}
