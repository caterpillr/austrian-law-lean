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

/-- **Frage:** Sie haben der Aufsichtsbehörde in der Steiermark anonym geschrieben, dass in Ihrer Gemeinde etwas rechtswidrig
läuft. Muss sie die Beschwerde weiter behandeln?
**Antwort:** Nein. In der Steiermark werden anonyme und pseudonyme Aufsichtsbeschwerden nicht weiter behandelt (§ 98a Abs 1
und 3 Stmk. GemO). -/
theorem steiermark_anonym :
    StmkGO.Aufsicht.weiterBehandeln ⟨true, true, true, false, .nein, false, false⟩ ⟨2027, 1, 4⟩ = some .nein := by decide +kernel

/-- **Frage:** Sie beschweren sich schriftlich und mit Ihrem Namen bei der Aufsichtsbehörde in der Steiermark. Über die Sache
läuft gerade ein Verwaltungsverfahren. Wird Ihre Beschwerde weiter behandelt?
**Antwort:** Nein. In der Steiermark sind Gegenstände anhängiger Verwaltungs- oder Gerichtsverfahren ausgenommen (§ 98a Abs 3
Stmk. GemO). -/
theorem steiermark_anhaengig :
    StmkGO.Aufsicht.weiterBehandeln ⟨true, true, false, false, .nein, false, true⟩ ⟨2027, 1, 4⟩ = some .nein := by decide +kernel

/-! ## Kann die Aufsicht noch etwas ändern? -/

/-- **Frage:** In Ihrer steirischen Gemeinde hat der Gemeinderat im Jänner 2027 einen gesetzwidrigen Beschluss gefasst, der keinen
Bescheid und keine Verordnung zum Gegenstand hat. Kann die Aufsichtsbehörde ihn am 8. Jänner 2030 noch aufheben?
**Antwort:** Nein. In der Steiermark ist die Aufhebung drei Jahre nach der Beschlussfassung nicht mehr zulässig (§ 100a Stmk.
GemO). Für Beschlüsse über Bescheide oder Verordnungen gilt § 100a nicht. -/
theorem steiermark_alter_beschluss :
    StmkGO.Aufsicht.beschlussAufhebbar false true .ja false false .ja ⟨2027, 1, 4⟩ ⟨2030, 1, 8⟩ = some .nein := by decide +kernel

/-- **Frage:** Die Aufsichtsbehörde stellt 2030 fest, dass ein Beschluss Ihres niederösterreichischen Gemeinderats von 2027
gegen ein Gesetz verstößt. Ist er aufzuheben?
**Antwort:** Ja, in Niederösterreich, wenn er keinen Bescheid und keine Verordnung zum Gegenstand hat und nicht schon
vollzogen ist, während ein Dritter gutgläubig Rechte erworben hat. § 92 NÖ Gemeindeordnung nennt dafür keine Frist. -/
theorem noe_alter_beschluss :
    NOeGO.Aufsicht.beschlussAufzuheben false .ja false false ⟨2030, 1, 8⟩ = some .ja := by decide +kernel

/-- **Frage:** Die Aufsichtsbehörde will in der Steiermark eine Verordnung Ihrer Gemeinde wegen Gesetzwidrigkeit aufheben,
ohne die Gemeinde vorher zu hören. Geht das?
**Antwort:** Nein. In der Steiermark ist der Gemeinde vorher Gelegenheit zur Äußerung zu geben (§ 100 Abs 2 Stmk. GemO; VfGH
V1/97). -/
theorem steiermark_ohne_anhoerung :
    StmkGO.Aufsicht.verordnungsPruefung .ja false ⟨2027, 1, 4⟩ = some .erstAnhoeren := by decide +kernel

/-! ## Ohne Voranschlag ins neue Jahr -/

open GemeindeOrdnung.Provisorium in
/-- **Frage:** Es ist August, und Ihre burgenländische Gemeinde hat noch immer keinen Voranschlag. Regelt § 69 Bgld. GemO,
wonach jetzt gehaushaltet wird?
**Antwort:** Nein. Im Burgenland regelt § 69 nur das erste Viertel und ein weiteres Vierteljahr. Zur Zeit danach sagt er
nichts. -/
theorem burgenland_august :
    grundlage .bgld ⟨false, false, false⟩ ⟨2027, 8, 2⟩ = some .nichtGeregelt := by decide +kernel

open GemeindeOrdnung.Provisorium in
/-- **Frage:** Ihre niederösterreichische Gemeinde hat im August noch keinen Voranschlag. Darf der Bürgermeister weiter die
laufende Verwaltung bezahlen, soweit das bei sparsamster Verwaltung notwendig ist?
**Antwort:** Ja. In Niederösterreich ermächtigt § 74 NÖ Gemeindeordnung ohne zeitliche Grenze, solange kein Voranschlag
beschlossen ist. -/
theorem noe_august :
    grundlage .noe ⟨false, false, false⟩ ⟨2027, 8, 2⟩ = some .buergermeisterErmaechtigt ∧
    ausgabeGedeckt .noe ⟨false, false, false⟩ ⟨2027, 8, 2⟩ ⟨false, true, true, .ja⟩ = some .ja := by decide +kernel

open GemeindeOrdnung.Provisorium in
/-- **Frage:** Sie sind Bürgermeisterin in Oberösterreich. Dürfen Sie während des Voranschlagsprovisoriums ein neues, freiwilliges
Vorhaben beginnen, das weder Bestehendes erhält noch eine Aufgabe oder Verpflichtung erfüllt?
**Antwort:** Nein, nicht nach § 78 Z 1 Oö. GemO. In Oberösterreich deckt er nur Mittel, die für Bestehendes, gesetzliche
Aufgaben oder rechtliche Verpflichtungen erforderlich sind. -/
theorem ooe_neues_vorhaben :
    ausgabeGedeckt .ooe ⟨false, false, false⟩ ⟨2027, 2, 1⟩ ⟨false, false, false, .ja⟩ = some .nein := by decide +kernel

/-! ## Der Gemeinderat selbst -/

/-- **Frage:** In Ihrem burgenländischen Gemeinderat mit 19 Mitgliedern sind durch Verzichte ohne Nachrücken nur noch 9 übrig.
Muss die Landesregierung ihn auflösen?
**Antwort:** Ja. Im Burgenland hat sie ihn aufzulösen, wenn die Zahl durch Verzicht unter die Hälfte sinkt (§ 93 Abs 1 Bgld.
GemO). Bei 10 verbleibenden Mitgliedern gilt das nicht. -/
theorem burgenland_unter_haelfte :
    BgldGO.Aufsicht.aufloesung ⟨.nein, .nein, .nein, .offen, 19, 9, true⟩ ⟨2027, 1, 4⟩ = some .muss ∧
    BgldGO.Aufsicht.aufloesung ⟨.nein, .nein, .nein, .offen, 19, 10, true⟩ ⟨2027, 1, 4⟩ = some .nicht := by decide +kernel

/-- **Frage:** In Ihrem niederösterreichischen Gemeinderat mit 19 Mandaten sind nach den Organwahlen nur noch 12 besetzt, also
mehr als die Hälfte. Kann die Auflösung trotzdem Pflicht sein?
**Antwort:** Ja. In Niederösterreich genügt es nach § 94 NÖ Gemeindeordnung, dass weniger als zwei Drittel der Mandate besetzt
sind. -/
theorem noe_zwei_drittel :
    NOeGO.Aufsicht.aufloesung ⟨.nein, .nein, .offen, 19, 12, true⟩ ⟨2027, 1, 4⟩ = some .muss := by decide +kernel

/-- **Frage:** Ihr steirischer Gemeinderat handelt seit Monaten nicht mehr ordnungsgemäß, die Gründe liegen aber außerhalb des
Einflusses der Gemeinde. Darf die Aufsicht ihn auflösen?
**Antwort:** Nein. In der Steiermark setzt § 103 Abs 1 Stmk. GemO voraus, dass die Gemeinde die Gründe selbst zu vertreten hat
(VwGH 93/01/0670). -/
theorem steiermark_nicht_zu_vertreten :
    StmkGO.Aufsicht.aufloesungZulaessig .ja .nein .ja ⟨2027, 1, 4⟩ = some .nein := by decide +kernel

end AustrianLawLean.Fragen.GemeindeAufsicht
