import AustrianLawLean.Grundlagen.Wertung

/-!
# Wer das Kraftfahrgesetz vollzieht: Behörde, Polizei, ASFINAG, Parkraumüberwachung (§§ 123 und 123a KFG)

Fassung: RIS, Kraftfahrgesetz 1967 (Gesetzesnummer `10011384`), geltende Fassung am 28. Dezember 2026. § 123 (`NOR40279610`), § 123a (`NOR40279603`).

* **Behörde:** Zuständig ist die Bezirkshauptmannschaft oder der Magistrat, in Städten mit Landespolizeidirektion als Sicherheitsbehörde diese. Für Fahrschulen nennt das Gesetz überall die Bezirksverwaltungsbehörde.
* **ASFINAG:** Ihre geschulten Organe kontrollieren Sondertransporte auf Autobahnen und Schnellstraßen. Sie dürfen die Fahrt stoppen und bis zu 6 500 Euro Sicherheit verlangen.
* **Parkraumüberwachung und Pickerl:** Ein Parkorgan darf ein fehlendes oder abgelaufenes Pickerl nur dort anzeigen, wo es dafür eine Verordnung gibt und die Gemeinde zugestimmt hat.
* **Wer ist gefahren?** Die Behörde fragt den Besitzer schriftlich oder telefonisch. Fragt sie trotzdem persönlich, muss er nach dem VwGH auch antworten. Dieselbe Behörde straft auch, wenn die Auskunft fehlt.
* **Seit wann:** § 123 gilt in dieser Fassung seit 1. Oktober 2026, § 123a seit 30. Juli 2026. Zum 29. Juli 2026 ist der einzige inhaltliche Unterschied der weggefallene Abs 3a über Ökopunkte. Für frühere Zeiten ist das Modell nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH `KFG 1967 §123` 103 Treffer, davon die 100 neuesten gelesen (viele betreffen den Rechtszug bis 2013), VfGH 6, OGH keine. `§123a` überall keine.

* **VwGH Ra 2016/02/0113, 9. 9. 2016** (`ECLI:AT:VWGH:2016:RA2016020113.L01`): Geht es um den Lufthunderter, führt das Verfahren auch in Innsbruck die Bezirksverwaltungsbehörde und nicht die Landespolizeidirektion.
* **VwGH 98/02/0214, 23. 11. 2001** (`ECLI:AT:VWGH:2001:1998020214.X01`): Hat der Besitzer im Strafverfahren einen Vertreter, muss die Behörde diesen nach dem Lenker fragen, auch am Telefon.
* **VwGH 90/02/0136, 28. 11. 1990** (`ECLI:AT:VWGH:1990:1990020136.X01`): Abs 4 ist nur eine Anordnung an die Behörde, »aus der die Partei keine Rechte für sich ableiten kann«. Der Besitzer muss auch antworten, wenn sie ohne Gefahr im Verzug mündlich fragt. Das betraf eine frühere Fassung mit demselben Grundsatz.

## Zweifel

* **Waage verweigert, aber doch gewogen:** Dann zählt im Modell das Ergebnis der Waage.

## Nicht modelliert

* @nicht-modelliert 10011384/p123/abs1/satz2: Hinweis des RIS auf aufgehobene Absätze.
* @nicht-modelliert 10011384/p123/abs2/satz1: Mitwirkung der Bundespolizei.
* @nicht-modelliert 10011384/p123/abs2/satz2: Aufgaben der Bundespolizei.
* @nicht-modelliert 10011384/p123/abs2/z1: Überwachung der Vorschriften.
* @nicht-modelliert 10011384/p123/abs2/z2: Maßnahmen für Strafverfahren.
* @nicht-modelliert 10011384/p123/abs2/z3: Einschreiten in den Fällen des Gesetzes.
* @nicht-modelliert 10011384/p123/abs2a/satz1: Die ASFINAG ist an Weisungen der Behörde gebunden.
* @nicht-modelliert 10011384/p123/abs2a/satz6: Der Lenker muss an der Kontrolle mitwirken.
* @nicht-modelliert 10011384/p123/abs2a/satz9: Kosten der Waage bei Überladung.
* @nicht-modelliert 10011384/p123/abs2a/satz11: Maßnahmen nach § 134 Abs 4 und 4a.
* @nicht-modelliert 10011384/p123/abs3/satz3: Andere Organe der Straßenaufsicht.
* @nicht-modelliert 10011384/p123/abs3/satz4: Hinweis des RIS auf den aufgehobenen Abs 3a.
* @nicht-modelliert 10011384/p123/abs3b/satz3: Weitergabe von Kennzeichen für Fahndung und Versicherung.
* @nicht-modelliert 10011384/p123a/abs1/satz2: Daten für die Karte.
* @nicht-modelliert 10011384/p123a/abs1/satz3: Name der Kontrollstelle auf der Karte.
* @nicht-modelliert 10011384/p123a/abs1/satz4: Prüfung durch das Ministerium.
* @nicht-modelliert 10011384/p123a/abs1/satz5: Auftrag zur Ausstellung.
* @nicht-modelliert 10011384/p123a/abs1/satz6: Kostenersatz.
* @nicht-modelliert 10011384/p123a/abs1/satz7: Höhe des Kostenersatzes durch Verordnung.
* @nicht-modelliert 10011384/p123a/abs2/z3: Eigene Karten des Verkehrsministers.
* @nicht-modelliert 10011384/p123a/abs3/satz1: Verlust oder Diebstahl ist sofort zu melden.
* @nicht-modelliert 10011384/p123a/abs3/satz2: Weitergabe an das Register.
* @nicht-modelliert 10011384/p123a/abs3/satz3: Anmerkung des RIS zum Dachverband.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 123 und 123a KFG: zuständige Behörde, Befugnisse von Polizei, ASFINAG und Parkraumüberwachung, Lenkererhebung, Kontrollkarten | `kfg_zustaendige_behoerde`, `asfinag_sondertransport`, `parkraumueberwachung_pickerl`

namespace AustrianLawLean.KFG.Zustaendigkeit

open Grundlagen.Wertung (Wertung)

/-- Eine Behörde. -/
inductive Behoerde where
  /-- Bezirkshauptmannschaft oder Magistrat. -/
  | bezirksverwaltung
  | landespolizeidirektion
  deriving DecidableEq, Repr

/-- § 123 Abs 1: Welche Behörde ist zuständig? `ausdruecklichBezirk`: Das Gesetz nennt für diese Sache die Bezirksverwaltungsbehörde, etwa bei Fahrschulen. `polizeistadt`: In der Gemeinde ist die Landespolizeidirektion zugleich Sicherheitsbehörde, etwa in Wien oder Graz.
    * @key 10011384/p123/abs1/satz1 -/
def zustaendig (ausdruecklichBezirk polizeistadt : Bool) : Behoerde :=
  if polizeistadt && !ausdruecklichBezirk then .landespolizeidirektion else .bezirksverwaltung

/-! ### ASFINAG (§ 123 Abs 2a) -/

/-- Welches Fahrzeug auf der Straße ist. -/
inductive Transport where
  /-- Mit einer Bewilligung wegen Größe oder Gewicht (§§ 82 Abs 5, 101 Abs 5, 104 Abs 9). -/
  | sondertransport
  /-- Eingeschränkt zugelassen (§ 39). -/
  | eingeschraenktZugelassen
  | gewoehnlich
  deriving DecidableEq, Repr

/-- § 123 Abs 2a Satz 2 bis 6: Darf ein Organ der Sondertransportkontrolle das Fahrzeug zur Kontrolle anhalten? Nur auf Straßen, die der ASFINAG zugewiesen sind, und nur für Sondertransporte.
    * @key 10011384/p123/abs2a/satz2
    * @key 10011384/p123/abs2a/satz3
    * @key 10011384/p123/abs2a/satz4
    * @key 10011384/p123/abs2a/satz5 -/
def asfinagDarfKontrollieren (t : Transport) (asfinagStrasse geschultesOrgan : Bool) : Bool :=
  t != .gewoehnlich && asfinagStrasse && geschultesOrgan

/-- § 123 Abs 2a Satz 7: Darf das Organ so viel als vorläufige Sicherheit verlangen? Bei einer Übertretung höchstens 6 500 Euro.
    * @key 10011384/p123/abs2a/satz7 -/
def sicherheitErlaubt (uebertretung : Bool) (euro : Nat) : Bool := uebertretung && decide (euro ≤ 6500)

/-- § 123 Abs 2a Satz 8: Darf das Organ die Weiterfahrt stoppen? Wenn die Bewilligung fehlt, Auflagen missachtet werden oder das Fahrzeug zu schwer ist.
    * @key 10011384/p123/abs2a/satz8 -/
def fahrtStoppen (ohneBewilligung auflageMissachtet zuSchwer : Bool) : Bool := ohneBewilligung || auflageMissachtet || zuSchwer

/-- § 123 Abs 2a Satz 10: Gilt das Fahrzeug als zu schwer? Wer nicht auf die Waage will, muss sich das vorhalten lassen. `gewogenZuSchwer`: Ergebnis der Waage, `none` ohne Wägung.
    * @key 10011384/p123/abs2a/satz10 -/
def giltAlsZuSchwer (gewogenZuSchwer : Option Bool) (verweigertWaage : Bool) : Bool := gewogenZuSchwer.getD verweigertWaage

/-! ### Gemeinde und Parkraumüberwachung (§ 123 Abs 3, 3b) -/

/-- § 123 Abs 3b Satz 1 und 2: Dürfen Organe der Parkraumüberwachung Strafverfahren wegen des Pickerls einleiten (§ 36 lit e)? Nur mit einer Verordnung des Landeshauptmanns, der die Gemeinde zugestimmt hat, in Polizeistädten auch die Landespolizeidirektion.
    * @key 10011384/p123/abs3b/satz1
    * @key 10011384/p123/abs3b/satz2 -/
def parkorganDarfPickerlPruefen (verordnung zustimmungGemeinde polizeistadt zustimmungPolizei : Bool) : Bool :=
  verordnung && zustimmungGemeinde && (!polizeistadt || zustimmungPolizei)

/-- § 123 Abs 3 Satz 1 und 2: Überträgt der Landeshauptmann der Gemeinde Kontrollen durch ihre Gemeindepolizei? Sie muss dort schon die Verkehrspolizei nach § 94c StVO haben, und es muss zweckmäßig sein. Fällt das weg, ist die Übertragung zu widerrufen oder einzuschränken.
    * @key 10011384/p123/abs3/satz1
    * @key 10011384/p123/abs3/satz2 -/
def gemeindepolizeiBetrauen (hatVerkehrspolizei : Bool) (zweckmaessig : Wertung) : Wertung := Wertung.und (Wertung.ofBool hatVerkehrspolizei) zweckmaessig

/-! ### Erhebungen (§ 123 Abs 4) -/

/-- Wie die Behörde nach dem Lenker fragt. -/
inductive Weg where
  | schriftlich
  | telefonisch
  /-- Etwa an der Wohnungstür. -/
  | persoenlich
  deriving DecidableEq, Repr

/-- § 123 Abs 4 Satz 1: Darf die Behörde auf diesem Weg nach dem Lenker fragen (§§ 103 Abs 2, 103a Abs 2)? Schriftlich oder telefonisch, persönlich nur bei Gefahr im Verzug. Antworten muss der Besitzer auch auf eine unzulässige persönliche Frage (VwGH 90/02/0136).
    * @key 10011384/p123/abs4/satz1 -/
def erhebungswegRichtig (w : Weg) (gefahrImVerzug : Bool) : Bool := w != .persoenlich || gefahrImVerzug

/-- Wer nach dem Lenker fragt und wer eine falsche oder fehlende Auskunft straft. -/
inductive Erhebungsstelle where
  /-- Die Behörde, die auch das Verkehrsdelikt straft. -/
  | strafbehoerde
  /-- Die sonst zuständige Behörde. -/
  | sonstZustaendige
  deriving DecidableEq, Repr

/-- § 123 Abs 4 Satz 2 und 3: Wer führt die Lenkererhebung und das Strafverfahren wegen der Auskunft?
    * @key 10011384/p123/abs4/satz2
    * @key 10011384/p123/abs4/satz3 -/
def erhebungDurch (wegenUebertretung strafbehoerdeIstBezirkOderLpd : Bool) : Erhebungsstelle :=
  if wegenUebertretung && strafbehoerdeIstBezirkOderLpd then .strafbehoerde else .sonstZustaendige

/-- § 123 Abs 5: Muss die Stelle der Behörde Auskunft geben? Behörden von Bund, Ländern und Gemeinden, AMS und Sozialversicherung müssen es, wenn die Behörde fragt und die Daten für Maßnahmen nach dem KFG von Bedeutung sein können. Ohne Anfrage dürfen sie Daten übermitteln, müssen aber nicht. Für andere Stellen und andere Daten sagt Abs 5 nichts (`offen`).
    * @key 10011384/p123/abs5/satz1
    * @key 10011384/p123/abs5/satz2 -/
def mussAuskunftGeben (genannteStelle angefragt bedeutsam : Bool) : Wertung :=
  if !(genannteStelle && bedeutsam) then .offen else Wertung.ofBool angefragt

/-! ### Kontrollkarten (§ 123a) -/

/-- Wer Fahrtschreiber kontrolliert. -/
inductive Kontrollorgan where
  | polizei | finanz | arbeitsinspektion | krankenkasse
  /-- Sachverständige nach § 125, Straßenaufsicht, Tiertransportkontrolle, Gemeindewache. -/
  | landesorgan
  deriving DecidableEq, Repr

/-- Wer die Kontrollkarte bestellt. -/
inductive Besteller where
  | innenminister | finanzminister | arbeitsminister | dachverband | landeshauptmann
  deriving DecidableEq, Repr

/-- § 123a Abs 1 Satz 1 und Abs 2: Wer bestellt die Kontrollkarte beim Verkehrsminister? Der Verkehrsminister kann auch selbst Karten haben (Z 3).
    * @key 10011384/p123a/abs1/satz1
    * @key 10011384/p123a/abs2/satz1
    * @key 10011384/p123a/abs2/z1
    * @key 10011384/p123a/abs2/z2
    * @key 10011384/p123a/abs2/z4
    * @key 10011384/p123a/abs2/z5
    * @key 10011384/p123a/abs2/z6 -/
def kontrollkarteBestellt (o : Kontrollorgan) : Besteller :=
  match o with
  | .polizei => .innenminister
  | .finanz => .finanzminister
  | .arbeitsinspektion => .arbeitsminister
  | .krankenkasse => .dachverband
  | .landesorgan => .landeshauptmann

/-! ### Sätze -/

/-- **Behörde:** Bezirkshauptmannschaft oder Magistrat, in Polizeistädten die Landespolizeidirektion. Für Fahrschulen ist es überall die Bezirksverwaltungsbehörde. -/
theorem kfg_zustaendige_behoerde :
    zustaendig false false = .bezirksverwaltung ∧ zustaendig false true = .landespolizeidirektion ∧ zustaendig true true = .bezirksverwaltung ∧ zustaendig true false = .bezirksverwaltung := by decide

/-- **ASFINAG:** Sie kontrolliert Sondertransporte auf ihren Straßen, keine gewöhnlichen Autos. Sie darf bis zu 6 500 Euro Sicherheit verlangen und die Fahrt stoppen. -/
theorem asfinag_sondertransport :
    asfinagDarfKontrollieren .gewoehnlich true true = false ∧ asfinagDarfKontrollieren .sondertransport true true = true ∧ asfinagDarfKontrollieren .eingeschraenktZugelassen true true = true ∧ asfinagDarfKontrollieren .sondertransport false true = false ∧ asfinagDarfKontrollieren .sondertransport true false = false ∧
    sicherheitErlaubt true 6500 = true ∧ sicherheitErlaubt true 6501 = false ∧ sicherheitErlaubt false 100 = false ∧ fahrtStoppen false false false = false ∧ fahrtStoppen true false false = true ∧ fahrtStoppen false true false = true ∧ fahrtStoppen false false true = true ∧
    giltAlsZuSchwer none true = true ∧ giltAlsZuSchwer none false = false ∧ giltAlsZuSchwer (some false) false = false ∧ giltAlsZuSchwer (some true) false = true := by decide

/-- **Pickerl am geparkten Auto:** Die Parkraumüberwachung darf nur anzeigen, wo es dafür eine Verordnung und die nötigen Zustimmungen gibt. -/
theorem parkraumueberwachung_pickerl :
    parkorganDarfPickerlPruefen true true false false = true ∧ parkorganDarfPickerlPruefen false true false false = false ∧ parkorganDarfPickerlPruefen true false false false = false ∧ parkorganDarfPickerlPruefen true true true false = false ∧ parkorganDarfPickerlPruefen true true true true = true ∧
    gemeindepolizeiBetrauen true .ja = .ja ∧ gemeindepolizeiBetrauen false .ja = .nein ∧ gemeindepolizeiBetrauen true .offen = .offen := by decide

/-- **Lenkererhebung:** per Brief oder Telefon, durch die Behörde, die auch straft. -/
theorem lenkererhebung_weg :
    erhebungswegRichtig .schriftlich false = true ∧ erhebungswegRichtig .telefonisch false = true ∧ erhebungswegRichtig .persoenlich false = false ∧ erhebungswegRichtig .persoenlich true = true ∧
    erhebungDurch true true = .strafbehoerde ∧ erhebungDurch true false = .sonstZustaendige ∧ erhebungDurch false true = .sonstZustaendige ∧ mussAuskunftGeben true true true = .ja ∧ mussAuskunftGeben false true true = .offen ∧ mussAuskunftGeben true false true = .nein ∧ mussAuskunftGeben true true false = .offen := by decide

/-- **Kontrollkarten:** Jede Kontrollstelle hat ihren eigenen Besteller. -/
theorem kontrollkarte_besteller :
    [Kontrollorgan.polizei, .finanz, .arbeitsinspektion, .krankenkasse, .landesorgan].map kontrollkarteBestellt = [.innenminister, .finanzminister, .arbeitsminister, .dachverband, .landeshauptmann] := by decide

end AustrianLawLean.KFG.Zustaendigkeit
