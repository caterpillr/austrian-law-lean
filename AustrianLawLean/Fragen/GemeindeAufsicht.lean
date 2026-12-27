import AustrianLawLean.NOeGO.Aufsicht
import AustrianLawLean.OoeGO.Aufsicht
import AustrianLawLean.StmkGO.Aufsicht
import AustrianLawLean.BgldGO.Aufsicht
import AustrianLawLean.GemeindeOrdnung.Provisorium

/-!
# Fragen: Aufsicht über die Gemeinde in Niederösterreich, Oberösterreich, der Steiermark und im Burgenland

Beispielfragen zur Gemeindeaufsicht und zum Haushalten ohne Voranschlag. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GemeindeAufsicht

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Sich bei der Aufsicht beschweren -/

/-- **Frage:** Ich habe der Aufsichtsbehörde in der Steiermark anonym geschrieben, dass in unserer Gemeinde etwas rechtswidrig
läuft. Muss sie die Beschwerde weiter behandeln?
**Antwort:** Nein. Aufsichtsbeschwerden müssen die Identität erkennen lassen; anonyme und pseudonyme werden nicht weiter
behandelt (§ 98a Abs 1 und 3 Stmk. GemO). -/
theorem steiermark_anonym :
    StmkGO.Aufsicht.weiterBehandeln ⟨true, true, false, .nein, false, false⟩ ⟨2027, 1, 4⟩ = some .nein := by decide +kernel

/-- **Frage:** Meine schriftliche Beschwerde mit Namen an die Aufsichtsbehörde in der Steiermark betrifft eine Sache, über die
gerade ein Verwaltungsverfahren läuft. Wird sie weiter behandelt?
**Antwort:** Nein. Gegenstände anhängiger Verwaltungs- oder Gerichtsverfahren sind ausgenommen (§ 98a Abs 3 Stmk. GemO). -/
theorem steiermark_anhaengig :
    StmkGO.Aufsicht.weiterBehandeln ⟨true, false, false, .nein, false, true⟩ ⟨2027, 1, 4⟩ = some .nein := by decide +kernel

/-! ## Kann die Aufsicht noch etwas ändern? -/

/-- **Frage:** Der Gemeinderat hat vor mehr als drei Jahren (Jänner 2027, heute 2030) einen gesetzwidrigen Beschluss gefasst.
Kann die Aufsichtsbehörde ihn in der Steiermark noch aufheben?
**Antwort:** Nein. Nach Ablauf von drei Jahren ab Beschlussfassung ist die Aufhebung nach § 100a nicht mehr zulässig (Stmk.
GemO). Die Ungültigkeit bestimmter Beschlüsse nach § 58a bleibt davon unberührt; sie ist nicht modelliert. -/
theorem steiermark_alter_beschluss :
    StmkGO.Aufsicht.beschlussAufhebbar true .ja false false .ja ⟨2027, 1, 4⟩ ⟨2030, 1, 8⟩ = some .nein := by decide +kernel

/-- **Frage:** Dieselbe Lage in Niederösterreich: Die Aufsichtsbehörde stellt 2030 fest, dass ein Beschluss von 2027 gegen ein
Gesetz verstößt. Ist er aufzuheben?
**Antwort:** Ja, im Modell, wenn der Beschluss keinen Bescheid und keine Verordnung zum Gegenstand hat und nicht schon
vollzogen ist, während ein Dritter gutgläubig Rechte erworben hat: § 92 NÖ Gemeindeordnung sagt, dass er dann aufzuheben ist,
und nennt an dieser Stelle keine Frist. -/
theorem noe_alter_beschluss :
    NOeGO.Aufsicht.beschlussAufzuheben false .ja false false ⟨2030, 1, 8⟩ = some .ja := by decide +kernel

/-- **Frage:** Die Aufsichtsbehörde will in der Steiermark eine Verordnung der Gemeinde wegen Gesetzwidrigkeit aufheben, ohne
die Gemeinde vorher zu hören. Geht das?
**Antwort:** Nein. Vorher ist der Gemeinde Gelegenheit zur Äußerung zu geben (§ 100 Abs 2 Stmk. GemO; VfGH V1/97). -/
theorem steiermark_ohne_anhoerung :
    StmkGO.Aufsicht.verordnungsPruefung .ja false ⟨2027, 1, 4⟩ = some .erstAnhoeren := by decide +kernel

/-! ## Ohne Voranschlag ins neue Jahr -/

open GemeindeOrdnung.Provisorium in
/-- **Frage:** Es ist August, und unsere burgenländische Gemeinde hat noch immer keinen Voranschlag. Regelt § 69 Bgld. GemO,
wonach jetzt gehaushaltet wird?
**Antwort:** Nein. § 69 regelt das erste Viertel und ein weiteres Vierteljahr; für die Zeit danach gibt das Modell „nicht
geregelt“. -/
theorem burgenland_august :
    grundlage .bgld ⟨false, false, false⟩ ⟨2027, 8, 2⟩ = some .nichtGeregelt := by decide +kernel

open GemeindeOrdnung.Provisorium in
/-- **Frage:** Unsere niederösterreichische Gemeinde hat im August noch keinen Voranschlag. Darf der Bürgermeister weiter die
laufende Verwaltung bezahlen, soweit das bei sparsamster Verwaltung notwendig ist?
**Antwort:** Ja. § 74 NÖ Gemeindeordnung setzt keine zeitliche Grenze: Er ermächtigt, solange kein Voranschlag beschlossen
ist. -/
theorem noe_august :
    grundlage .noe ⟨false, false, false⟩ ⟨2027, 8, 2⟩ = some .buergermeisterErmaechtigt ∧
    ausgabeGedeckt .noe ⟨false, false, false⟩ ⟨2027, 8, 2⟩ ⟨false, true, true, .ja⟩ = some .ja := by decide +kernel

open GemeindeOrdnung.Provisorium in
/-- **Frage:** Kann eine oberösterreichische Bürgermeisterin während des Voranschlagsprovisoriums ein neues, freiwilliges
Vorhaben beginnen, das weder Bestehendes erhält noch eine Aufgabe oder Verpflichtung erfüllt?
**Antwort:** Nein, nicht nach § 78 Z 1 Oö. GemO: Er deckt nur Mittel, die für Bestehendes, gesetzliche Aufgaben oder
rechtliche Verpflichtungen erforderlich sind. -/
theorem ooe_neues_vorhaben :
    ausgabeGedeckt .ooe ⟨false, false, false⟩ ⟨2027, 2, 1⟩ ⟨false, false, false, .ja⟩ = some .nein := by decide +kernel

/-! ## Der Gemeinderat selbst -/

/-- **Frage:** Im burgenländischen Gemeinderat mit 19 Mitgliedern sind durch Verzichte ohne Nachrücken nur noch 9 übrig. Muss
die Landesregierung ihn auflösen?
**Antwort:** Ja. Sinkt die Zahl durch Verzicht unter die Hälfte, hat sie ihn aufzulösen (§ 93 Abs 1 Bgld. GemO). Bei 10
verbleibenden Mitgliedern gilt das nicht. -/
theorem burgenland_unter_haelfte :
    BgldGO.Aufsicht.aufloesung ⟨.nein, .nein, .nein, .offen, 19, 9, true⟩ ⟨2027, 1, 4⟩ = some .muss ∧
    BgldGO.Aufsicht.aufloesung ⟨.nein, .nein, .nein, .offen, 19, 10, true⟩ ⟨2027, 1, 4⟩ = some .nicht := by decide +kernel

/-- **Frage:** Im niederösterreichischen Gemeinderat mit 19 Mandaten sind nach den Organwahlen nur noch 12 besetzt, also mehr als
die Hälfte. Kann die Auflösung trotzdem Pflicht sein?
**Antwort:** Ja. Nach § 94 NÖ Gemeindeordnung genügt es im Modell, dass weniger als zwei Drittel der Mandate besetzt sind. -/
theorem noe_zwei_drittel :
    NOeGO.Aufsicht.aufloesung ⟨.nein, .nein, .offen, 19, 12, true⟩ ⟨2027, 1, 4⟩ = some .muss := by decide +kernel

/-- **Frage:** Der Gemeinderat einer steirischen Gemeinde handelt seit Monaten nicht mehr ordnungsgemäß, die Gründe liegen aber
außerhalb ihres Einflusses. Darf die Aufsicht den Gemeinderat auflösen?
**Antwort:** Nein. § 103 Abs 1 Stmk. GemO setzt voraus, dass die Gemeinde die Gründe selbst zu vertreten hat (VwGH
93/01/0670). -/
theorem steiermark_nicht_zu_vertreten :
    StmkGO.Aufsicht.aufloesungZulaessig .ja .nein .ja ⟨2027, 1, 4⟩ = some .nein := by decide +kernel

end AustrianLawLean.Fragen.GemeindeAufsicht
