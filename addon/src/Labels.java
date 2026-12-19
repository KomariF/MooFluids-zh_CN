package komarif.moozh;

import java.util.regex.Pattern;
import net.minecraft.client.resources.language.I18n;

public final class Labels {
    private Labels() {}
    private static final Pattern TIME = Pattern.compile("Cooldown: ([0-9]+)m ([0-9]+)s");

    public static String translate(String text) {
        if (text == null || !I18n.exists("moozh.fluid")) return text;
        if (text.endsWith(" chance"))
            return I18n.get("moozh.chance", text.substring(0, text.length() - " chance".length()));
        if (text.startsWith("Cooldown: ")) {
            var match = TIME.matcher(text);
            if (match.matches()) return I18n.get("moozh.cooldown", match.group(1), match.group(2));
        }
        return switch (text.trim()) {
            case "Fluid:" -> I18n.get("moozh.fluid");
            case "Status: Ready to generate" -> I18n.get("moozh.producing");
            case "Tank: Full" -> I18n.get("moozh.tank_full");
            case "Empty" -> I18n.get("moozh.tank_empty");
            case "Place cow and crush with anvil" -> I18n.get("moozh.capture");
            case "Can be Milked" -> I18n.get("moozh.ready");
            default -> text;
        };
    }
}
