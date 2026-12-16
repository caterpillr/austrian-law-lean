import AustrianLawLean.KBGG.KinderbetreuungsgeldAllaussagen

/-!
# Fragen: Kinderbetreuungsgeld (Konto, Partnerschaftsbonus, Wochengeld)

Beispielfragen an `KBGG/KinderbetreuungsgeldAllaussagen.lean`. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.KinderbetreuungsgeldAllaussagen

open KBGG.Kinderbetreuungsgeld KBGG.KinderbetreuungsgeldAllaussagen

/-- **Frage:** Ich beziehe 124 Tage Kinderbetreuungsgeld, mein Mann 190 Tage. Bekommen wir den Partnerschaftsbonus?
    Und bei 186 Tagen? **Antwort:** Nein bei 190 Tagen, Ja bei 186 Tagen (im Modell geprüft sind nur die Tage- und die Prozentregel, nicht Antrag und übrige Voraussetzungen). Beide haben zwar mindestens 124 Tage, aber bei
    190 Tagen bezieht der Mann mehr als 60 % der gemeinsamen 314 Tage (§ 5b KBGG: der eine mindestens 40 %, der andere
    maximal 60 %); bei 186 Tagen sind es genau 60 % von 310. Wenn ich 124 Tage beziehe, darf der andere Elternteil also höchstens 186 Tage beziehen (`bonus_bei_124_gdw`). -/
theorem frage_bonus_124_zu_190 :
    partnerschaftsbonus 124 190 = false ∧ partnerschaftsbonus 124 186 = true := by
  decide

/-- **Frage:** Ich bekomme als Wochengeld 60 Euro am Tag und wähle das einkommensabhängige Kinderbetreuungsgeld. Bleibt
    mir an einem Tag, an dem ich Wochengeld bekomme, daneben etwas ausgezahlt? **Antwort:** Nein, an diesen Tagen, im Modell. Der Tagesbetrag wäre 80 % von 60 Euro, also 48 Euro; er
    ruht nach § 6 Abs 1 KBGG „in der Höhe des Wochengeldes“, und das Wochengeld ist höher. Das gilt allgemein ab 41,14
    Euro Wochengeld am Tag (`ruhen_eae_gdw`); darunter bleibt ein Rest. Das Modell nimmt an, dass es dasselbe Wochengeld
    zu denselben Tagen ist; nach dem Wochengeld gebührt der Tagesbetrag wieder voll (die Tage sind nicht modelliert). -/
theorem frage_wochengeld_60_euro :
    eaeTagesbetragCent 6000 = 4800 ∧ ausgezahltBeiWochengeld (eaeTagesbetragCent 6000) 6000 = 0 ∧
    ausgezahltBeiWochengeld (eaeTagesbetragCent 3000) 3000 = 1114 := by
  decide

/-- **Frage:** Wenn ich das Konto auf die längste Dauer von 851 Tagen ausdehne, sinkt der Tagesbetrag auf 17,64 Euro?
    **Antwort:** Offen. Das Modell rechnet den Gesamtbetrag von 15 016,10 Euro durch 851 und rundet ab: 17,64 Euro. Das
    Gesetz sagt aber nur, der Tagesbetrag verringere sich „im gleichen Verhältnis“ (§ 5 Abs 1 KBGG); wie gerundet wird,
    steht dort nicht. Bei jeder Dauer geht dabei weniger als ein Cent je Tag verloren (`konto_rundungsverlust`). -/
theorem frage_konto_851_tage :
    kontoTagesbetragCent 851 = 1764 ∧ kontoGesamtCent - 851 * kontoTagesbetragCent 851 < 851 := by
  decide

end AustrianLawLean.Fragen.KinderbetreuungsgeldAllaussagen
