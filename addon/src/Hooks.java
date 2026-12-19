package komarif.moozh.mixin;

import komarif.moozh.Labels;
import net.minecraft.network.chat.Component;
import net.minecraft.network.chat.MutableComponent;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.Pseudo;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.ModifyArg;
import org.spongepowered.asm.mixin.injection.Redirect;

@Pseudo
@Mixin(targets = {"com.portingdeadmods.moofluids.compat.jade.FluidCowJarJadePlugin", "com.portingdeadmods.moofluids.compat.jade.MFJadePlugin"}, remap = false)
abstract class Jade {
    @ModifyArg(method = "appendTooltip", index = 0, require = 0, remap = false,
        at = @At(value = "INVOKE", remap = false,
            target = "Lnet/minecraft/network/chat/Component;literal(Ljava/lang/String;)Lnet/minecraft/network/chat/MutableComponent;"))
    private String moozh$translate(String text) {
        return Labels.translate(text);
    }
}

@Pseudo
@Mixin(targets = {"com.portingdeadmods.moofluids.compat.jei.FluidCowBreedingCategory"}, remap = false)
abstract class Breeding {
    @ModifyArg(method = "draw", index = 0, require = 0, remap = false,
        at = @At(value = "INVOKE", remap = false,
            target = "Lnet/minecraft/network/chat/Component;literal(Ljava/lang/String;)Lnet/minecraft/network/chat/MutableComponent;"))
    private String moozh$translate(String text) {
        return Labels.translate(text);
    }
}

// Integrated server only. Keep the original English fallback for clients without the pack.
@Pseudo
@Mixin(targets = "com.portingdeadmods.moofluids.MFCommands", remap = false)
abstract class CommandLabels {
    @Redirect(method = {"dumpAllExistingFluids", "dumpAllCowFluids"}, require = 0, remap = false,
        at = @At(value = "INVOKE", remap = false,
            target = "Lnet/minecraft/network/chat/Component;literal(Ljava/lang/String;)Lnet/minecraft/network/chat/MutableComponent;"))
    private static MutableComponent moozh$heading(String text) {
        if (text.startsWith("Existing Fluids: "))
            return Component.translatableWithFallback("moozh.existing", "Existing Fluids: %s", text.substring("Existing Fluids: ".length()));
        if (text.startsWith("Cow fluids: "))
            return Component.translatableWithFallback("moozh.cows", "Cow fluids: %s", text.substring("Cow fluids: ".length()));
        return Component.literal(text);
    }
}
