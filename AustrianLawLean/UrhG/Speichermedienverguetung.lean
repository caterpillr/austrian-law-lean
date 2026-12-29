import AustrianLawLean.UrhG.Vervielfaeltigung

/-!
# Speichermedien- und Reprographievergütung: wer zahlt, wann sie entfällt, wann es Geld zurückgibt (§ 42b UrhG)

Fassung: RIS, Urheberrechtsgesetz (Gesetzesnummer `10001848`), geltende Fassung am 29. Dezember 2026, CC BY 4.0. § 42b (`NOR40210997`).

Die Privatkopie ist erlaubt (§ 42, `UrhG/Nutzung.lean`), aber nicht immer gratis: Dafür gibt es eine Vergütung auf Speichermedien und auf Kopiergeräte. Beides sind getrennte Fragen.

* **Wer zahlt (Abs 3):** wer Speichermedien oder Geräte als erster gewerbsmäßig in Verkehr bringt, für das Gerät in Schulen und Kopierläden zusätzlich der Betreiber. Weitere Händler haften wie ein Bürge und Zahler.
* **Endverbraucher:** Sie schulden nach Abs 3 nichts. Sie können bezahlte Vergütung für Speichermedien zurückverlangen, wenn sie diese nicht für Privatkopien nutzen (Abs 6 Z 2).
* **Wann nicht (Abs 2a, Abs 7):** bei nur geringfügigem Nachteil, bei Speichermedien auch wenn glaubhaft niemand Privatkopien damit macht.
* **Nur über Verwertungsgesellschaften (Abs 5).**
* **Geltung:** Gerechnet ist die Fassung vom 29. Dezember 2026. § 42b gilt in dieser Fassung seit 28. Dezember 2018. Ältere Fälle sind nicht geprüft.

## Rechtsprechung

Gelesen als Rechtssätze (RIS Justiz, am 29. Dezember 2026), nicht im Volltext.

* RS0131322: Die Zahlungspflicht für Trägermaterial besteht nach richtlinienkonformer Lesart »nur bei Abgabe an Zwischenhändler und an solche natürliche Personen als Endnutzer besteht, die das Material nicht für ihr Unternehmen beziehen«. Ausgenommen ist nur eine für den Lieferanten erkennbare Abgabe an Unternehmen oder juristische Personen (RS0131324: Material, das »nicht erkennbar für ein Unternehmen bestellt« wurde, bleibt erfasst). Das rechnet `abnehmerSchliesstTraegerverguetungAus`.
* RS0142725: Wer als Erster Cloud-Speicher gewerbsmäßig zur Verfügung stellt, hat dafür »eine Speichermedienvergütung zu leisten«, soweit nicht nur ein geringfügiger Nachteil entsteht. Cloud-Speicher zählt damit zu den Speichermedien; die Werte der Funktionen sind so zu lesen.

## Zweifel

* **Frist für die Rückzahlung:** § 42b nennt keine Frist. Wann der Anspruch verjährt, rechnet das Modell nicht.
* **„In der Regel“ bei den 11 % (Abs 4 Z 8):** Die Grenze ist eine Soll-Regel bei der Bemessung. Das Modell prüft nur, ob sie eingehalten ist oder ausnahmsweise überschritten werden darf.

## Nicht modelliert

* @nicht-modelliert 10001848/p42b/abs4/z1: Abwägungsgesichtspunkt für die Höhe (bisherige Sätze), ohne Rechenregel.
* @nicht-modelliert 10001848/p42b/abs4/z2: Abwägungsgesichtspunkt (Sätze in anderen Staaten), ohne Rechenregel.
* @nicht-modelliert 10001848/p42b/abs4/z3: Abwägungsgesichtspunkt (Schaden für Urheber), ohne Rechenregel.
* @nicht-modelliert 10001848/p42b/abs4/z4: Abwägungsgesichtspunkt (Vorteile), ohne Rechenregel.
* @nicht-modelliert 10001848/p42b/abs4/z5: Abwägungsgesichtspunkt (Ausmaß der Nutzung), ohne Rechenregel.
* @nicht-modelliert 10001848/p42b/abs4/z6: Abwägungsgesichtspunkt (Eigenschaften der Geräte), ohne Rechenregel.
* @nicht-modelliert 10001848/p42b/abs4/z7: Abwägungsgesichtspunkt (Interessen der Händler), ohne Rechenregel.
* @nicht-modelliert 10001848/p42b/abs4/z9: Abwägungsgesichtspunkt für die Betreibervergütung (Art, Standort, Verwendung), ohne Rechenregel.
* @nicht-modelliert 10001848/p42b/abs4/satz1: Einleitung der Bemessungsumstände.
* @nicht-modelliert 10001848/p42b/abs9: Formvorschrift für Rechnungen (Hinweis auf die Vergütung) für jede Veräußerung dieser Waren, ohne weitere Voraussetzung.
* @nicht-modelliert 10001848/p42b/abs8: Organisationspflicht der Verwertungsgesellschaft (einfacher Weg auf der Website), eine Wertung ohne Merkmale.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 42b UrhG: Speichermedien- und Reprographievergütung, Zahlungspflicht, Entfall, Rückzahlung | `zahlungspflicht_beispiele`, `urhg_rueckzahlung_beispiele`

namespace AustrianLawLean.UrhG.Speichermedienverguetung

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 42b Abs 1, 2a und 7: Besteht Anspruch auf Speichermedienvergütung? `werkGesendetVerfuegbarOderAufMedium`: gesendet, zur Verfügung gestellt oder auf handelsüblichem Speichermedium festgehalten.
    `privatkopieZuErwarten`: seiner Art nach zu erwartende Vervielfältigung nach § 42 Abs 2 bis 7. `medienGewerbsmaessigInland`: geeignete Speichermedien kommen im Inland gewerbsmäßig in Verkehr.
    `geringfuegigerNachteil` (Abs 2a). `nichtBenutztGlaubhaft`: Der Zahlungspflichtige macht glaubhaft, dass niemand Privatkopien damit macht (Abs 7).
    * @key 10001848/p42b/abs1
    * @key 10001848/p42b/abs2a
    * @key 10001848/p42b/abs7 -/
def speichermedienAnspruch (werkGesendetVerfuegbarOderAufMedium privatkopieZuErwarten medienGewerbsmaessigInland geringfuegigerNachteil : Wertung) (nichtBenutztGlaubhaft : Bool) : Wertung :=
  allesErfuellt [werkGesendetVerfuegbarOderAufMedium, privatkopieZuErwarten, medienGewerbsmaessigInland, geringfuegigerNachteil.nicht, ofBool (!nichtBenutztGlaubhaft)]

/-- Womit die Reprographievergütung verbunden ist (§ 42b Abs 2). -/
inductive Anlass where
  /-- Ein Vervielfältigungsgerät kommt im Inland gewerbsmäßig entgeltlich in Verkehr (Z 1). -/
  | geraetVerkauf
  /-- Ein Gerät wird in Schule, Hochschule, Ausbildung, Forschung, öffentlicher Bibliothek oder gegen Entgelt betrieben (Z 2). -/
  | geraetBetrieb
  /-- Ein Gerät steht bei jemandem, auf den weder Z 1 noch Z 2 zutrifft. -/
  | privatesGeraet
  deriving DecidableEq, Repr

/-- § 42b Abs 2 und 2a: Besteht Anspruch auf Reprographievergütung für diesen Anlass? `kopienZuErwarten`: Von dem Werk sind seiner Art nach Kopien zum eigenen Gebrauch zu erwarten.
    * @key 10001848/p42b/abs2/satz1
    * @key 10001848/p42b/abs2/z1
    * @key 10001848/p42b/abs2/z2 -/
def reprographieAnspruch (anlass : Anlass) (kopienZuErwarten geringfuegigerNachteil : Wertung) : Wertung :=
  allesErfuellt [ofBool (anlass != .privatesGeraet), kopienZuErwarten, geringfuegigerNachteil.nicht]

/-- **Kopiergerät und Festplatte:** Das verkaufte Kopiergerät und das Kopiergerät im Kopierladen lösen die Vergütung aus, das Gerät zu Hause nicht für sich. Bei geringfügigem Nachteil entfällt beides, die Festplatte auch bei glaubhaft ausschließlich anderer Nutzung. -/
theorem urhg_anspruch_beispiele :
    reprographieAnspruch .geraetVerkauf ja nein = ja ∧ reprographieAnspruch .geraetBetrieb ja nein = ja ∧ reprographieAnspruch .privatesGeraet ja nein = nein ∧ reprographieAnspruch .geraetVerkauf ja ja = nein ∧
    reprographieAnspruch .geraetVerkauf nein nein = nein ∧ speichermedienAnspruch ja ja ja nein false = ja ∧ speichermedienAnspruch ja ja ja nein true = nein ∧ speichermedienAnspruch ja ja ja ja false = nein ∧
    speichermedienAnspruch ja nein ja nein false = nein ∧ speichermedienAnspruch nein ja ja nein false = nein ∧ speichermedienAnspruch ja ja nein nein false = nein ∧ speichermedienAnspruch ja offen ja nein false = offen := by decide

/-- Wer mit dem Gerät oder Medium zu tun hat (§ 42b Abs 3). -/
inductive Rolle where
  /-- Bringt als erster gewerbsmäßig in Verkehr, von einer Stelle im In- oder Ausland aus. -/
  | ersterInverkehrbringer
  /-- Bringt im Inland gewerbsmäßig, aber nicht als erster in Verkehr oder hält feil. -/
  | weitererHaendler
  /-- Betreibt das Vervielfältigungsgerät. -/
  | betreiber
  /-- Kauft für sich. -/
  | letztverbraucher
  deriving DecidableEq, Repr

/-- Was zur Zahlung verpflichtet. -/
inductive Verguetungsart where
  | speichermedien | geraet | betreiber
  deriving DecidableEq, Repr

/-- Die Art der Haftung. -/
inductive Haftung where
  /-- Schuldet die Vergütung selbst. -/
  | schuldner
  /-- Haftet wie ein Bürge und Zahler. -/
  | buergeUndZahler
  /-- Nach § 42b Abs 3 nicht Zahlungspflichtiger. -/
  | nichtNachAbs3
  deriving DecidableEq, Repr

/-- § 42b Abs 3: Wer haftet wofür? Die Befreiung des weiteren Händlers gilt nur für die Speichermedienvergütung: wenn er im Halbjahr Medien mit nicht mehr als 10 000 Stunden Spieldauer bezieht oder Kleinunternehmer im Sinn des UStG 1994 ist.
    * @key 10001848/p42b/abs3/satz1
    * @key 10001848/p42b/abs3/z1
    * @key 10001848/p42b/abs3/z2 -/
def haftung (rolle : Rolle) (art : Verguetungsart) (stundenImHalbjahr : Nat) (kleinunternehmer : Bool) : Haftung :=
  match art, rolle with
  | .betreiber, .betreiber => .schuldner
  | .betreiber, _ => .nichtNachAbs3
  | _, .ersterInverkehrbringer => .schuldner
  | .geraet, .weitererHaendler => .buergeUndZahler
  | .speichermedien, .weitererHaendler => if stundenImHalbjahr ≤ 10000 || kleinunternehmer then .nichtNachAbs3 else .buergeUndZahler
  | _, _ => .nichtNachAbs3

/-- **Wer zahlt:** Importeur und Hersteller schulden, ein großer Händler haftet mit, ein Kleinunternehmer oder ein kleiner Bezieher haftet für Speichermedien nicht, für Geräte schon. Endverbraucher schulden nichts. -/
theorem zahlungspflicht_beispiele :
    haftung .ersterInverkehrbringer .speichermedien 100 true = .schuldner ∧ haftung .ersterInverkehrbringer .geraet 100 true = .schuldner ∧ haftung .weitererHaendler .speichermedien 10001 false = .buergeUndZahler ∧
    haftung .weitererHaendler .speichermedien 10000 false = .nichtNachAbs3 ∧ haftung .weitererHaendler .speichermedien 50000 true = .nichtNachAbs3 ∧ haftung .weitererHaendler .geraet 10 true = .buergeUndZahler ∧
    haftung .letztverbraucher .speichermedien 0 false = .nichtNachAbs3 ∧ haftung .letztverbraucher .geraet 0 false = .nichtNachAbs3 ∧ haftung .betreiber .betreiber 0 false = .schuldner ∧
    haftung .betreiber .speichermedien 0 false = .nichtNachAbs3 ∧ haftung .ersterInverkehrbringer .betreiber 0 false = .nichtNachAbs3 := by decide

/-- Wer das Trägermaterial vom ersten Inverkehrbringer bekommt. -/
inductive Abnehmer where
  | zwischenhaendler | privatperson
  /-- Natürliche Person, die das Material für ihr Unternehmen erwirbt. -/
  | unternehmenFuerSich
  /-- Juristische Person als Endverbraucherin, etwa ein Verein. -/
  | juristischePerson
  deriving DecidableEq, Repr

/-- § 42b Abs 3 Z 1 in der Lesart des OGH (RS0131322, RS0131324): Schließt der Abnehmer die Trägervergütung aus? Ja bei juristischen Personen und Unternehmern als Endverbrauchern, wenn das für den Lieferanten erkennbar ist. `nein` heißt nur: Der Abnehmer schließt sie nicht aus; ob sie geschuldet ist, hängt an Abs 1 und am Rückerstattungssystem.
    * @key 10001848/p42b/abs3/z1 -/
def abnehmerSchliesstTraegerverguetungAus (a : Abnehmer) (erkennbar : Wertung) : Wertung := match a with
  | .zwischenhaendler | .privatperson => nein
  | .unternehmenFuerSich | .juristischePerson => erkennbar

/-- **Firmenkunde und Verein:** Ist für den Lieferanten erkennbar, dass ein Unternehmen oder eine juristische Person für sich kauft, entfällt die Trägervergütung; beim Privatkunden und Zwischenhändler nicht deshalb. -/
theorem urhg_abnehmer_beispiele :
    abnehmerSchliesstTraegerverguetungAus .privatperson ja = nein ∧ abnehmerSchliesstTraegerverguetungAus .zwischenhaendler ja = nein ∧ abnehmerSchliesstTraegerverguetungAus .unternehmenFuerSich ja = ja ∧
    abnehmerSchliesstTraegerverguetungAus .unternehmenFuerSich nein = nein ∧ abnehmerSchliesstTraegerverguetungAus .juristischePerson ja = ja ∧ abnehmerSchliesstTraegerverguetungAus .juristischePerson offen = offen := by decide

/-- § 42b Abs 3 Z 1 letzter Halbsatz: Sind die Gerichte im Sprengel des ersten Wiener Bezirks zuständig? Nur gesagt für den Beklagten ohne allgemeinen Gerichtsstand im Inland.
    * @key 10001848/p42b/abs3/z1 -/
def gerichtWienInnereStadt42b (allgemeinerGerichtsstandImInland : Bool) : Wertung := if allgemeinerGerichtsstandImInland then offen else ja

/-- § 42b Abs 4 Z 8: Ist die Soll-Grenze der Gerätevergütung von 11 % des typischen Preisniveaus eingehalten? Ein Überschreiten ist zulässig, soweit eine fast ausschließliche Nutzung für Vergütungsfälle empirisch nachgewiesen wird. Preisniveau 0 ergibt `offen`.
    * @key 10001848/p42b/abs4/z8 -/
def elfProzentEingehalten (verguetungCent preisniveauCent : Nat) (fastAusschliesslichNachgewiesen : Wertung) : Wertung :=
  if preisniveauCent == 0 then offen else oder (ofBool (decide (100 * verguetungCent ≤ 11 * preisniveauCent))) fastAusschliesslichNachgewiesen

/-- **Elf Prozent:** Bei einem Preisniveau von 100 Euro sind 11 Euro gerade noch eingehalten, 11,01 Euro nur bei nachgewiesener fast ausschließlicher Nutzung. -/
theorem elf_prozent_grenze :
    elfProzentEingehalten 1100 10000 nein = ja ∧ elfProzentEingehalten 1101 10000 nein = nein ∧ elfProzentEingehalten 1101 10000 ja = ja ∧ elfProzentEingehalten 1101 10000 offen = offen ∧ elfProzentEingehalten 0 0 nein = offen ∧
    gerichtWienInnereStadt42b false = ja ∧ gerichtWienInnereStadt42b true = offen := by decide

/-- Was der Rückzahlungswerber gekauft hat. -/
inductive Ware where
  | speichermedium | geraet
  deriving DecidableEq, Repr

/-- § 42b Abs 6: Muss die Verwertungsgesellschaft zurückzahlen? Z 1: wer vor der Veräußerung an den Letztverbraucher ins Ausland ausführt. Z 2: der Letztverbraucher von Speichermedien, dessen Preis die bezahlte Vergütung einschließt und der sie nicht für Privatkopien nutzt oder nutzen lässt.
    Zurückzuzahlen sind nur bezahlte Vergütungen. Die Tatsachen müssen glaubhaft gemacht werden.
    * @key 10001848/p42b/abs6/satz1
    * @key 10001848/p42b/abs6/z1
    * @key 10001848/p42b/abs6/z2
    * @key 10001848/p42b/abs6/s1 -/
def rueckzahlung (ausfuehrtVorLetztverbraucher letztverbraucher : Bool) (ware : Ware) (verguetungBezahlt preisEnthaeltVerguetung nichtFuerPrivatkopien tatsachenGlaubhaft : Wertung) : Wertung :=
  allesErfuellt [tatsachenGlaubhaft, verguetungBezahlt, oder (ofBool ausfuehrtVorLetztverbraucher)
    (allesErfuellt [ofBool (letztverbraucher && ware == .speichermedium), preisEnthaeltVerguetung, nichtFuerPrivatkopien])]

/-- **Geld zurück:** Wer eine Speicherkarte nur für eigene Fotos und Firmendaten nützt und die Vergütung bezahlt hat, bekommt sie zurück, wenn er das glaubhaft macht. Für ein Kopiergerät gibt es diese Rückzahlung nicht. Wer ausführt, bekommt sie auch für Geräte. -/
theorem urhg_rueckzahlung_beispiele :
    rueckzahlung false true .speichermedium ja ja ja ja = ja ∧ rueckzahlung false true .geraet ja ja ja ja = nein ∧ rueckzahlung false true .speichermedium ja ja nein ja = nein ∧ rueckzahlung false true .speichermedium ja nein ja ja = nein ∧
    rueckzahlung false true .speichermedium nein ja ja ja = nein ∧ rueckzahlung false true .speichermedium ja ja ja nein = nein ∧ rueckzahlung false false .speichermedium ja ja ja ja = nein ∧
    rueckzahlung true false .geraet ja nein nein ja = ja ∧ rueckzahlung true false .geraet ja nein nein nein = nein ∧ rueckzahlung true false .geraet nein nein nein ja = nein ∧
    nurUeberVerwertungsgesellschaft ja true = ja ∧ nurUeberVerwertungsgesellschaft ja false = nein ∧ nurUeberVerwertungsgesellschaft nein true = nein := by decide

/-- **Nur über die Verwertungsgesellschaft:** Auch ein bestehender Anspruch auf Speichermedien- oder Reprographievergütung hilft dem einzelnen Urheber nicht.
    * @key 10001848/p42b/abs5 -/
theorem verguetung_nur_ueber_verwertungsgesellschaft :
    nurUeberVerwertungsgesellschaft (speichermedienAnspruch ja ja ja nein false) false = nein ∧ nurUeberVerwertungsgesellschaft (speichermedienAnspruch ja ja ja nein false) true = ja ∧
    nurUeberVerwertungsgesellschaft (reprographieAnspruch .geraetVerkauf ja nein) false = nein := by decide

end AustrianLawLean.UrhG.Speichermedienverguetung
