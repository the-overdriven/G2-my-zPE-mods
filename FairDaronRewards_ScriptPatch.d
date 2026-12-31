/*
In unmodded game, you can donate a total of 1000 gold to Daron, 
but it doesn't make sense to donate more than 50 gold at once, 
as you'll reach the limit sooner and the reward for each donation 
is the same regardless of the gold given at one time anyway.

My script alteration makes Daron rewards more fair:
- Donating 200 gold rewards the same as donating 50 gold four times.
- Donating 100 gold rewards the same as donating 50 gold twice.

Now you can try out suboptimal donation options without worry and hear different responses. 
Let Innos light shine upon you.
*/

META
{
    Parser = Game
    MergeMode = TRUE
};

var int daron_spende_now;

// Script Patch changed the signature from B_DaronSegen() to B_DaronSegen(var int gold).
// Split larger donations into 50-gold steps and pass each one to the original function,
// so a 100/200-gold donation gives the same rewards as two/four 50-gold donations.
func void B_DaronSegen(var int gold)
{
    if(gold < 50)
    {
        // e.g. B_DaronSegen(0) from DIA_Daron_Spenden_Info - leave untouched
        B_DaronSegen_old(gold);
    }
    else
    {
        daron_spende_now = gold;
        daron_spende_step();
    };
};

func void daron_spende_step()
{
    daron_spende_now = daron_spende_now - 50;
    B_DaronSegen_old(50);

    if(daron_spende_now >= 50)
    {
        daron_spende_step();
    }
    else if(daron_spende_now > 0)
    {
        B_DaronSegen_old(daron_spende_now);
    };
};
