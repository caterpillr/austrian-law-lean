import AustrianLawLean.Grundlagen.Jugendschutz
import AustrianLawLean.Grundlagen.Wertung

/-!
# Oö. Jugendschutzgesetz 2001 (Querschnitt: Ausgehzeiten, Alkohol, Tabak)

Fassung: RIS, geltende Fassung am 3. Dezember 2026. § 2: LOO40027111 (in Kraft seit 1. September
2026), § 5: LOO40019668, § 8: LOO40024476. (Querschnitt: die übrigen Bestimmungen des Gesetzes sind
in `stand.json` als `offen` vermerkt.)

§ 2 Z 1 bis 4 Oö. JSchG 2001: „Im Sinn dieses Landesgesetzes sind:
1. Jugendliche: Minderjährige bis zur Vollendung des 18. Lebensjahres;
2. Erwachsene: Personen, die das 18. Lebensjahr vollendet haben;
3. Erziehungsberechtigte: Eltern, Elternteile oder sonstige Personen, denen im Einzelfall nach
   bürgerlichem Recht ein Erziehungsrecht zusteht;
4. Aufsichtspersonen: Erziehungsberechtigte sowie Erwachsene, denen die Aufsicht über einen
   Jugendlichen a) im Rahmen ihrer beruflichen Tätigkeit zukommt, b) vom Erziehungsberechtigten dauernd
   oder im Einzelfall anvertraut wurde oder c) auf Grund einer Entscheidung des Gerichts oder durch
   Maßnahmen im Rahmen der Kinder- und Jugendhilfe übertragen wurde.“

§ 5 Abs 1 Oö. JSchG 2001: „Jugendlichen ist der Aufenthalt an allgemein zugänglichen Orten (zB Plätze,
Straßen, Parks, Freigelände), in Gastgewerbebetrieben im Sinn der Gewerbeordnung 1994, in
Buschenschenken, bei öffentlichen Veranstaltungen im Sinn des Oö. Veranstaltungssicherheitsgesetzes
und Kinovorführungen erlaubt
1. ohne Begleitung einer Aufsichtsperson
   a) bis zum vollendeten 14. Lebensjahr von 5.00 bis 22.00 Uhr,
   b) vom vollendeten 14. bis zum vollendeten 16. Lebensjahr von 5.00 bis 24.00 Uhr,
   c) ab dem vollendeten 16. Lebensjahr ohne zeitliche Begrenzung,
2. in Begleitung einer Aufsichtsperson bis zum vollendeten 16. Lebensjahr ohne zeitliche Begrenzung,
   sofern dies mit den Zielen gemäß § 1 Abs. 1 Z 1 vereinbar ist und das Wohl des Jugendlichen nicht
   gefährdet ist.“

§ 8 Oö. JSchG 2001 (Auszug): „(1) Jugendlichen bis zum vollendeten 16. Lebensjahr ist der der Erwerb, der
Besitz und der Konsum von alkoholischen Getränken verboten. Jugendlichen ab dem vollendeten
16. Lebensjahr ist der Erwerb, der Besitz und der Konsum von gebrannten alkoholischen Getränken, auch
in Form von Mischgetränken, verboten. […]
(1a) Jugendlichen ist der Erwerb, der Besitz und der Konsum von Tabakerzeugnissen und verwandten
Erzeugnissen […] und von tabakfreien Nikotinbeuteln verboten. […]
(2) An Jugendliche dürfen keine Waren abgegeben werden, die sie im Sinn der Abs. 1 und 1a nicht
erwerben, besitzen und konsumieren dürfen. […]
(3) Ausgenommen vom Verbot gemäß Abs. 1 und 1a sind Jugendliche in Erfüllung der Aufgaben ihrer
beruflichen Ausbildung oder Beschäftigung. […]
(4) Jugendlichen ist die missbräuchliche Verwendung von Drogen und Stoffen, die nicht unter das
Suchtmittelgesetz fallen […], verboten.“
Das doppelte „der der“ in Abs 1 steht so im RIS; ausgelassen sind auch die Anmerkungen des RIS.

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Befunde

* **Strengste Ausgehzeiten für 12- bis 15-Jährige in Österreich (§ 5 Abs 1 Z 1):** Bis 14 nur bis
  **22:00 Uhr** (eine Stunde früher als Wien, Burgenland, Kärnten, NÖ, Steiermark, Tirol, Vorarlberg),
  von 14 bis 16 nur bis **24:00 Uhr** (0:00 Uhr, eine Stunde früher als alle acht anderen Länder!).
  „24:00 Uhr“ wird im Minutenmodell als der volle Tag von 5:00 bis 23:59 (inkl. Mitternacht 0:00)
  abgebildet (`strenger_als_23_und_1`).
* **Kein allgemeiner „rechtfertigender Grund“ im Gesetzestext:** Anders als in Wien, NÖ, Burgenland,
  Kärnten, Salzburg, Tirol und Vorarlberg sieht § 5 Abs 1 keine Heimweg-Ausnahme vor.
* **Keine Ortsbeschränkung bei Alkohol und Tabak (§ 8):** Verbote gelten nach dem Wortlaut überall,
  auch in einer Privatwohnung (`privat_auch_verboten`).
* **Ausnahme für Berufsausbildung und Beschäftigung (§ 8 Abs 3):** Lehrlinge (etwa in der Gastronomie
  oder im Handel) dürfen in Erfüllung ihrer beruflichen Aufgaben mit Alkohol und Tabak umgehen.
* **Gesetzliche Befristung (§ 15 Abs 4):** Als einziges österreichisches Jugendschutzgesetz ist das
  gesamte Oö. JSchG 2001 befristet — es tritt nach § 15 Abs 4 mit Ablauf des 31. Dezember 2028 außer
  Kraft (falls es nicht wieder verlängert wird).

## Nicht modelliert

* Schriftliche Einverständniserklärung für betraute Aufsichtspersonen (§ 5 Abs 1a) und Gefährdung des
  Wohls des Jugendlichen (§ 5 Abs 1 Z 2).
* Lokale mit Aufenthaltsverbot (§ 5 Abs 2), Verordnungen nach Abs 3, Berufsbildungsausnahme (§ 8 Abs 3)
  in der allgemeinen Signatur (dafür `stoffVerbotenMitBeruf`), sowie Testkäufe, Glücksspiel, Medien, Strafen.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.OoeJSchG

open Grundlagen

/-- § 2 Z 1: Jugendlicher (Minderjähriger unter 18). -/
def jung (alter : Nat) : Bool := alter < 18

/-- § 2 Z 4: Aufsichtsperson (Erziehungsberechtigter oder volljährige betraute Person). -/
def istAufsichtsperson (b : Begleitung) : Bool :=
  b.erziehungsberechtigt || (18 ≤ b.alter && b.aufsichtAnvertraut)

/-- § 5 Abs 1 Z 2 und Abs 1a: Zählt die Aufsichtsperson für die Ausgehzeit? Wem die Eltern die Aufsicht anvertraut haben
    (§ 2 Z 4 lit b, `vonElternAnvertraut`), braucht eine schriftliche Einverständniserklärung (`erklaerungMitgefuehrt`), außer bei
    internen Aktivitäten einer Jugendorganisation im Landesjugendbeirat (`internJugendorganisation`). -/
def begleitungMitErklaerung (b : Begleitung) (vonElternAnvertraut erklaerungMitgefuehrt internJugendorganisation : Bool) : Bool :=
  istAufsichtsperson b &&
    (b.erziehungsberechtigt || !vonElternAnvertraut || erklaerungMitgefuehrt || internJugendorganisation)

/-- Ohne Erklärung zählt die von den Eltern betraute Person nicht; Eltern, andere Aufsichtspersonen und interne
    Jugendorganisations-Aktivitäten brauchen keine. -/
theorem erklaerung_noetig :
    begleitungMitErklaerung ⟨20, false, true, false⟩ true false false = false ∧
    begleitungMitErklaerung ⟨20, false, true, false⟩ true true false = true ∧
    begleitungMitErklaerung ⟨20, false, true, false⟩ true false true = true ∧
    begleitungMitErklaerung ⟨20, false, true, false⟩ false false false = true ∧
    begleitungMitErklaerung ⟨40, true, false, false⟩ true false false = true ∧
    begleitungMitErklaerung ⟨17, false, true, false⟩ true true true = false := by
  decide

/-- § 5 Abs 1 Z 1: 5:00 bis 22:00 (unter 14), 5:00 bis 24:00 inkl. 0:00 (14–15), ab 16 frei. -/
def erlaubteZeit (alter : Nat) (t : Uhrzeit) : Bool :=
  if alter < 14 then Uhrzeit.zwischen (Uhrzeit.um 5 0) (Uhrzeit.um 22 0) t
  else if alter < 16 then Uhrzeit.zwischen (Uhrzeit.um 5 0) (Uhrzeit.um 0 0) t
  else true

/-- § 5 Abs 1: Ist der Aufenthalt erlaubt? (Ohne Heimweg-Ausnahme, da im Gesetz nicht vorgesehen.) -/
def aufenthaltErlaubt (a : Aufenthalt) : Bool :=
  if !(a.ort.allgemeinZugaenglich || a.ort.oeffentlicheVeranstaltung) then true
  else if jung a.alter && a.behoerdlichBeschraenkt then false
  else
    let beg := match a.begleitung with | some b => istAufsichtsperson b | none => false
    erlaubteZeit a.alter a.zeit || beg

/-- § 8 Abs 1, 1a und 4 (ohne Berufsausnahme): Ist die Handlung verboten (ohne Ortsbeschränkung)? -/
def stoffVerboten (alter : Nat) (s : Stoff) (_h : Handlung) (_o : Ort) (medizinisch : Bool) : Bool :=
  jung alter && match s with
    | .alkoholfrei => false
    | .bierWein => alter < 16
    | .spirituose | .nikotin => true
    | .rauschmittel => !medizinisch

/-- § 8 Abs 1, 1a und 3: Mit Berücksichtigung der Berufsausbildungs- und Beschäftigungsausnahme. -/
def stoffVerbotenMitBeruf (alter : Nat) (s : Stoff) (h : Handlung) (o : Ort) (medizinisch : Bool)
    (beruflicheAufgabe : Bool) : Bool :=
  match s with
  | .bierWein | .spirituose | .nikotin => !beruflicheAufgabe && stoffVerboten alter s h o medizinisch
  | _ => stoffVerboten alter s h o medizinisch

/-- § 8 Abs 2: Abgabeverbot (ohne Ortsbeschränkung). -/
def abgabeVerboten (alter : Nat) (s : Stoff) (_o : Ort) : Bool :=
  jung alter && match s with
    | .alkoholfrei => false
    | .bierWein => alter < 16
    | .spirituose | .nikotin => true
    | .rauschmittel => false  -- nicht modelliert; `Jugendschutz.darfAbgeben` gibt `none`

/-- Oberösterreich ist ab 22:01 (unter 14) und ab 0:01 (14–15) strenger als die 23-Uhr- und
    1-Uhr-Regel. -/
theorem strenger_als_23_und_1 :
    erlaubteZeit 13 (Uhrzeit.um 22 0) = true ∧
    erlaubteZeit 13 (Uhrzeit.um 22 30) = false ∧
    erlaubteZeit 15 (Uhrzeit.um 0 0) = true ∧
    erlaubteZeit 15 (Uhrzeit.um 0 30) = false := by
  decide

/-- § 8 kennt keine Ortsbeschränkung: Alkohol unter 16 und Tabak unter 18 sind nach dem Wortlaut
    auch privat verboten. -/
theorem privat_auch_verboten :
    stoffVerboten 15 .bierWein .konsumieren Ort.privat false = true ∧
    abgabeVerboten 15 .bierWein Ort.privat = true := by
  decide

/-- Ab 16 gelten keine Ausgehzeiten mehr (vorbehaltlich einer Verordnung nach Abs 3). -/
theorem ab_16_keine_ausgehzeit (a : Aufenthalt) (h16 : 16 ≤ a.alter)
    (hb : a.behoerdlichBeschraenkt = false) : aufenthaltErlaubt a = true := by
  have h14 : ¬ a.alter < 14 := by omega
  have h16' : ¬ a.alter < 16 := by omega
  simp [aufenthaltErlaubt, erlaubteZeit, h14, h16', hb]

/-- § 8 Abs 1a: „und von tabakfreien Nikotinbeuteln verboten“ (Berufsausnahme nach Abs 3 nicht berücksichtigt). -/
def nikotinbeutelVerboten (alter : Nat) : Grundlagen.Wertung.Wertung :=
  if jung alter then .ja else .nein

end AustrianLawLean.OoeJSchG
