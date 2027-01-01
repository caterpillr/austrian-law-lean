import AustrianLawLean.ASchG.Arbeitgeberpflichten
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Nach der Untersuchung: geeignet oder nicht (§§ 52 bis 55 ASchG)

Fassung: RIS, ArbeitnehmerInnenschutzgesetz (Gesetzesnummer `10008910`), geltende Fassung am 28. Dezember 2026. § 6 (`NOR40144392`), § 52 (`NOR40144426`), § 52a (`NOR40196067`), § 53 (`NOR40149486`), § 54 (`NOR12108951`), § 55 (`NOR12108952`).

Dazu aus der Verordnung über die Gesundheitsüberwachung (BGBl. II Nr. 27/1997): § 4 (`NOR40161232`), § 6a (`NOR40161235`).

* **Was der Chef erfährt:** Der Arzt teilt ihm mit, wenn jemand geeignet ist. Ist jemand nicht geeignet, muss er ihm sagen, dass die Gefahren am Arbeitsplatz neu zu beurteilen sind. Der Befund mit den medizinischen Einzelheiten geht an das Arbeitsinspektorat und auf Verlangen an die untersuchte Person.
* **Wer entscheidet:** das Arbeitsinspektorat mit Bescheid. Bei „geeignet“ kann der Bescheid entfallen.
* **Nicht geeignet:** Ab diesem Bescheid ist die Arbeit mit der genannten Tätigkeit verboten, bis eine neue Untersuchung oder das Arbeitsinspektorat sie wieder zulässt. Eine Beschwerde ändert daran vorerst nichts.
* **Seit wann:** § 52 gilt in dieser Fassung seit 1. Jänner 2013, § 52a seit 1. August 2017, § 53 seit 1. Jänner 2014, § 54 seit 1. Juli 1995, § 55 seit 1. März 1997. Frühere Zeiten sind nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH, OGH und VfGH zu `ASchG §52`, `§52a`, `§53`, `§54` und `§55`, kein Treffer.

## Zweifel

* **Arzt sagt „nicht geeignet“, aber es gibt noch keinen Bescheid:** § 54 knüpft das Verbot an den Bescheid. Ob der Betrieb die Person bis dahin mit dieser Arbeit beschäftigen darf, sagt der Abschnitt nicht, das Ergebnis ist `offen`. Weiß der Betrieb aber, dass die Person dabei wegen ihrer Gesundheit besonders gefährdet wäre, darf er sie schon nach § 6 Abs 3 ASchG nicht damit beschäftigen.
* **Geeignet nur unter einer Bedingung:** Das Arbeitsinspektorat kann die Eignung davon abhängig machen, dass der Betrieb bestimmte Maßnahmen trifft. Das Verbot in § 54 Abs 2 nennt nur die Nichteignung. Ob die Arbeit verboten ist, solange die Maßnahmen fehlen, ist deshalb `offen`.
* **Der Chef kann trotzdem etwas ahnen:** Der Arzt muss ihm sagen, wenn die Gefahren am Arbeitsplatz neu zu beurteilen sind (§ 6a Abs 3 der Verordnung). Das ist nach „nicht geeignet“ immer nötig. Im Verfahren über den Bescheid ist er außerdem Partei.
* **Neue Untersuchung zu früh:** Der Bescheid nennt, wann eine neue Untersuchung frühestens stattfinden soll. Was gilt, wenn sie früher „geeignet“ ergibt, ist `offen`.
* **Kündigung nach „nicht geeignet“:** Das Gesetz verbietet nur die genannte Tätigkeit. Ob der Betrieb eine andere Arbeit anbieten muss, steht nicht in diesen Paragrafen.

## Nicht modelliert

* @nicht-modelliert 10008910/p52/z1: einheitliche Richtlinien für die Untersuchung.
* @nicht-modelliert 10008910/p52/z2: Ergebnisse in einem Befund festhalten.
* @nicht-modelliert 10008910/p52/z3: Beurteilung „geeignet“ oder „nicht geeignet“.
* @nicht-modelliert 10008910/p52a/t1/satz1: elektronische Übermittlung.
* @nicht-modelliert 10008910/p52a/t1/satz2: Zweck der elektronischen Übermittlung.
* @nicht-modelliert 10008910/p52a/t1/satz3: Verschlüsselung.
* @nicht-modelliert 10008910/p52a/t1/satz5: längere Aufbewahrung im Einzelfall.
* @nicht-modelliert 10008910/p52a/t1/satz6: Ermächtigung für eine Verordnung.
* @nicht-modelliert 10008910/p53/abs1: Überprüfung durch die Ärzte der Arbeitsinspektion.
* @nicht-modelliert 10008910/p53/abs4: Abschrift und Anhörung des untersuchenden Arztes.
* @nicht-modelliert 10008910/p53/abs9: Übermittlung an die Unfallversicherung für die Forschung.
* @nicht-modelliert 10008910/p54/abs1/satz1: Eignung mit Einschränkungen, Einleitung.
* @nicht-modelliert 10008910/p55/abs1/satz1: Vorgehen bei Hörtests und besonderen Untersuchungen, Einleitung.
* @nicht-modelliert 10008910/p55/abs1/z1: Richtlinien für diese Untersuchungen.
* @nicht-modelliert 10008910/p55/abs1/z2: Befund festhalten.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 52 bis 55 ASchG: was der Arbeitgeber erfährt, Bescheid über die Eignung, Verbot der Tätigkeit, Aufhebung | `chef_erfaehrt_keinen_befund`, `verbot_erst_ab_bescheid`, `bekannte_gefahr_verbietet_sofort`, `beschwerde_ohne_aufschub`

namespace AustrianLawLean.ASchG.UntersuchungBeurteilung

open Grundlagen Grundlagen.Wertung

/-- Art der Untersuchung. -/
inductive Untersuchung where
  /-- Eignungs- oder Folgeuntersuchung (§ 49), auch der erste Hörtest (§ 50 Abs 1). -/
  | eignung
  /-- Wiederkehrender Hörtest (§ 50 Abs 2). -/
  | hoertest
  /-- Besondere Untersuchung auf eigenen Wunsch (§ 51). -/
  | besondere
  deriving DecidableEq, Repr

/-- Wer eine Auskunft bekommt. -/
inductive Empfaenger where
  | untersuchtePerson
  | arbeitgeber
  | arbeitsinspektorat
  deriving DecidableEq, Repr

/-- Auskunft nach der Untersuchung. -/
inductive Auskunft where
  /-- Befund mit den medizinischen Ergebnissen. -/
  | befund
  /-- Schriftliche Beurteilung „geeignet“. -/
  | geeignet
  /-- Beurteilung „nicht geeignet“. -/
  | nichtGeeignet
  /-- Bestätigung, dass die Untersuchung stattgefunden hat. -/
  | bestaetigung
  /-- Hinweis, dass die Gefahren am Arbeitsplatz zu überprüfen sind (§ 6a der Verordnung), jedenfalls bei „nicht geeignet“. -/
  | gefahrenPruefen
  deriving DecidableEq, Repr

/-- Wann der untersuchende Arzt eine Auskunft weitergeben muss. -/
inductive Pflicht where
  | vonSichAus
  | aufVerlangen
  /-- Diese Paragrafen verpflichten den Arzt nicht dazu. -/
  | keine
  deriving DecidableEq, Repr

/-- § 52 Z 5 bis 7, § 55 Abs 1 Z 3 sowie § 4 Abs 2 und § 6a Abs 3 der Verordnung über die Gesundheitsüberwachung: Muss der untersuchende Arzt diese Auskunft geben?
    * @key 10008910/p52/t1/satz1
    * @key 10008910/p52/z5
    * @key 10008910/p52/z6
    * @key 10008910/p52/z7
    * @key 10008910/p55/abs1/z3 -/
def arztGibt : Untersuchung → Auskunft → Empfaenger → Pflicht
  | _, .befund, .untersuchtePerson => .aufVerlangen
  | _, .gefahrenPruefen, .arbeitgeber => .vonSichAus
  | .eignung, .befund, .arbeitsinspektorat | .eignung, .geeignet, .arbeitsinspektorat | .eignung, .nichtGeeignet, .arbeitsinspektorat => .vonSichAus
  | .eignung, .geeignet, .untersuchtePerson | .eignung, .geeignet, .arbeitgeber => .vonSichAus
  | .hoertest, .bestaetigung, .arbeitgeber => .vonSichAus
  | _, _, _ => .keine

/-- § 53 Abs 2 und § 55 Abs 2: Müssen auch die Ärzte der Arbeitsinspektion den Befund erklären? Nur der untersuchten Person und nur auf Verlangen.
    * @key 10008910/p53/abs2
    * @key 10008910/p55/abs2 -/
def inspektionErklaert (e : Empfaenger) (verlangt : Bool) : Bool := e = .untersuchtePerson && verlangt

/-- § 53 Abs 3 Satz 3: Darf das Arbeitsinspektorat im Verfahren diese Tatsache dem Arbeitgeber mitteilen? `verschwiegen`: Sie unterliegt der ärztlichen Verschwiegenheit. `zustimmung`: Die untersuchte Person ist einverstanden.
    * @key 10008910/p53/abs3/satz3 -/
def arbeitgeberErfaehrt (verschwiegen zustimmung : Bool) : Bool := !verschwiegen || zustimmung

/-- § 53 Abs 3 Satz 1 und Abs 5: Kann der Bescheid über die Eignung entfallen? `ueberpruefungOhneAuflagen`: Die Überprüfung bestätigt die Eignung, zusätzliche Maßnahmen sind nicht nötig. `antrag`: Arbeitgeber oder untersuchte Person beantragen einen Bescheid.
    * @key 10008910/p53/abs3/satz1
    * @key 10008910/p53/abs3/satz2
    * @key 10008910/p53/abs5 -/
def bescheidKannEntfallen (arztSagtGeeignet ueberpruefungOhneAuflagen antrag : Bool) : Bool :=
  arztSagtGeeignet && ueberpruefungOhneAuflagen && !antrag

/-- Bescheid über die Nichteignung (§ 54). -/
structure Nichteignung where
  /-- Erlassung des Bescheids. -/
  erlassen : Datum
  /-- Tag, ab dem das Verbot nach einer Frist im Bescheid wirkt (Abs 3). Ohne Frist wirkt es sofort. -/
  wirksamAb : Option Datum
  /-- Abs 4: Tag, ab dem eine neue Untersuchung frühestens stattfinden soll. Nur wenn die Eignung absehbar wiederkommt. -/
  neuFruehestens : Option Datum
  /-- Tag einer Folgeuntersuchung mit der Beurteilung „geeignet“. -/
  geeignetAm : Option Datum
  /-- Abs 5: Tag, an dem das Arbeitsinspektorat das Verbot mit Bescheid aufgehoben hat. -/
  aufgehobenAm : Option Datum
  deriving DecidableEq, Repr

/-- § 54 Abs 2 bis 5: Ist die im Bescheid genannte Tätigkeit an diesem Tag verboten? Vor der Erlassung ist es `offen`, siehe `verbotenOhneBescheid`. Bei absehbarer Besserung genügt eine neue Untersuchung mit „geeignet“, sonst braucht es einen Bescheid.
    * @key 10008910/p54/abs2
    * @key 10008910/p54/abs3
    * @key 10008910/p54/abs4
    * @key 10008910/p54/abs5 -/
def verboten (b : Nichteignung) (tag : Datum) : Wertung :=
  if tag.lt b.erlassen then .offen
  else if b.wirksamAb.any tag.lt then .nein
  else if b.aufgehobenAm.any (·.le tag) then .nein
  else match b.neuFruehestens, b.geeignetAm with
    | some f, some g => if tag.lt g then .ja else if f.le g then .nein else .offen
    | _, _ => .ja

/-- Stand der Beurteilung, bevor eine Entscheidung nach § 54 vorliegt. -/
inductive OhneBescheid where
  | arztSagtGeeignet
  | arztSagtNichtGeeignet
  deriving DecidableEq, Repr

/-- § 54 Abs 2 mit § 6 Abs 3: Ist die Tätigkeit schon ohne Bescheid verboten? `besondereGefahr`: Die Person wäre dabei wegen ihrer Gesundheit besonders gefährdet oder könnte andere gefährden. `bekannt`: Der Arbeitgeber weiß es. -/
def verbotenOhneBescheid (s : OhneBescheid) (besondereGefahr : Wertung) (bekannt : Bool) : Wertung :=
  Wertung.oder (Arbeitgeberpflichten.wegenGesundheitVerboten besondereGefahr bekannt) (match s with | .arztSagtGeeignet => .nein | .arztSagtNichtGeeignet => .offen)

/-- § 54 Abs 1 Z 2: Der Bescheid stellt die Eignung nur unter der Bedingung fest, dass der Arbeitgeber bestimmte Maßnahmen trifft. Ist die Tätigkeit verboten? `getroffen`: Er hat sie getroffen.
    * @key 10008910/p54/abs1/z2 -/
def verbotenBeiBedingung (getroffen : Wertung) : Wertung := Wertung.und getroffen.nicht .offen

/-- Bescheide, gegen die jemand Beschwerde erhebt. -/
inductive Bescheid where
  | eignung
  /-- Kürzerer Abstand bis zur nächsten Untersuchung. -/
  | kuerzererAbstand
  /-- Anderer Bescheid nach dem ASchG. Dafür gilt § 53 Abs 8 nicht. -/
  | anderer
  deriving DecidableEq, Repr

/-- § 53 Abs 8: Schiebt eine Beschwerde die Wirkung des Bescheids auf? Für andere Bescheide sagt dieser Absatz nichts.
    * @key 10008910/p53/abs8 -/
def beschwerdeSchiebtAuf : Bescheid → Wertung
  | .eignung | .kuerzererAbstand => .nein
  | .anderer => .offen

/-- Ergebnis der Überprüfung des Abstands durch das Arbeitsinspektorat. -/
inductive Ueberpruefung where
  | nichtsGeaendert
  /-- Bescheid mit kürzerem Abstand in Monaten (§ 53 Abs 6, § 54 Abs 1 Z 1). -/
  | verkuerzt (monate : Nat)
  /-- Mitteilung, dass die vom Arzt vorgesehene Verkürzung nicht nötig ist (§ 53 Abs 7). -/
  | verkuerzungUnnoetig
  deriving DecidableEq, Repr

/-- § 52 Z 4, § 53 Abs 6 und 7: Monate bis zur nächsten Untersuchung. `ueblich`: Abstand nach der Verordnung. `arzt`: kürzerer Abstand laut Beurteilung.
    * @key 10008910/p52/z4
    * @key 10008910/p53/abs6
    * @key 10008910/p53/abs7
    * @key 10008910/p54/abs1/z1 -/
def abstandMonate (ueblich : Nat) (arzt : Option Nat) : Ueberpruefung → Nat
  | .nichtsGeaendert => min ueblich (arzt.getD ueblich)
  | .verkuerzt m => min ueblich m
  | .verkuerzungUnnoetig => ueblich

/-- § 52a Satz 4: Wann löscht die Arbeitsinspektion einen elektronisch übermittelten Befund? Nach zehn Jahren, am Ende des Kalenderjahres.
    * @key 10008910/p52a/t1/satz4 -/
def geloeschtMitAblauf (uebermittelt : Datum) : Datum := ⟨(uebermittelt.plusJahre 10).jahr, 12, 31⟩

/-- **Der Chef bekommt keinen Befund:** Er erfährt vom Arzt, wenn jemand geeignet ist. Sonst erfährt er nur, dass die Gefahren neu zu beurteilen sind. Bei einem Hörtest bekommt er nur die Bestätigung, dass er stattgefunden hat. -/
theorem chef_erfaehrt_keinen_befund :
    (∀ u, arztGibt u .befund .arbeitgeber = .keine) ∧ arztGibt .eignung .geeignet .arbeitgeber = .vonSichAus ∧ arztGibt .eignung .nichtGeeignet .arbeitgeber = .keine ∧ arztGibt .eignung .gefahrenPruefen .arbeitgeber = .vonSichAus ∧
    arztGibt .hoertest .bestaetigung .arbeitgeber = .vonSichAus ∧ arztGibt .hoertest .geeignet .arbeitgeber = .keine ∧ arztGibt .besondere .bestaetigung .arbeitgeber = .keine := by
  refine ⟨fun u => by cases u <;> rfl, ?_⟩; decide

/-- **Eigener Befund:** Wer untersucht wurde, bekommt ihn auf Verlangen vom Arzt. Auch die Arbeitsinspektion muss ihn erklären. -/
theorem eigener_befund_auf_verlangen :
    (∀ u, arztGibt u .befund .untersuchtePerson = .aufVerlangen) ∧ arztGibt .eignung .geeignet .untersuchtePerson = .vonSichAus ∧ arztGibt .eignung .nichtGeeignet .untersuchtePerson = .keine ∧
    inspektionErklaert .untersuchtePerson true = true ∧ inspektionErklaert .untersuchtePerson false = false ∧ inspektionErklaert .arbeitgeber true = false := by
  refine ⟨fun u => by cases u <;> rfl, ?_⟩; decide

/-- **Arbeitsinspektorat:** Es bekommt bei Eignungs- und Folgeuntersuchungen alles, bei Hörtests und besonderen Untersuchungen nichts. -/
theorem arbeitsinspektorat_bekommt_eignungsbefunde :
    arztGibt .eignung .befund .arbeitsinspektorat = .vonSichAus ∧ arztGibt .eignung .geeignet .arbeitsinspektorat = .vonSichAus ∧ arztGibt .eignung .nichtGeeignet .arbeitsinspektorat = .vonSichAus ∧
    arztGibt .hoertest .befund .arbeitsinspektorat = .keine ∧ arztGibt .besondere .befund .arbeitsinspektorat = .keine := by decide

/-- **Medizinische Geheimnisse:** Der Arbeitgeber erfährt sie im Verfahren nur mit Zustimmung. -/
theorem geheimnis_nur_mit_zustimmung : arbeitgeberErfaehrt true false = false ∧ arbeitgeberErfaehrt true true = true ∧ arbeitgeberErfaehrt false false = true := by decide

/-- **Bescheid:** Er kann nur entfallen, wenn Arzt und Überprüfung sich einig sind und ihn niemand beantragt. -/
theorem bescheid_auf_antrag :
    bescheidKannEntfallen true true false = true ∧ bescheidKannEntfallen true true true = false ∧ bescheidKannEntfallen false true false = false ∧ bescheidKannEntfallen true false false = false := by decide

/-- **Verbot erst ab dem Bescheid:** Nennt er eine Frist, greift es erst danach. Was vor dem Bescheid gilt, ist offen. Ohne absehbare Besserung hebt nur ein neuer Bescheid das Verbot auf. -/
theorem verbot_erst_ab_bescheid :
    let b : Nichteignung := ⟨⟨2027, 3, 1⟩, some ⟨2027, 4, 1⟩, none, some ⟨2027, 9, 1⟩, some ⟨2027, 10, 1⟩⟩
    verboten b ⟨2027, 2, 28⟩ = .offen ∧ verboten b ⟨2027, 3, 1⟩ = .nein ∧ verboten b ⟨2027, 3, 31⟩ = .nein ∧ verboten b ⟨2027, 4, 1⟩ = .ja ∧ verboten b ⟨2027, 9, 30⟩ = .ja ∧ verboten b ⟨2027, 10, 1⟩ = .nein ∧
    verboten { b with wirksamAb := none } ⟨2027, 3, 1⟩ = .ja ∧ verboten { b with wirksamAb := none } ⟨2027, 2, 28⟩ = .offen := by decide +kernel

/-- **Noch kein Bescheid:** Hat der Arzt „nicht geeignet“ gesagt und weiß der Betrieb von der besonderen Gefahr für die Person, darf er sie nicht mehr damit beschäftigen. Sonst ist es offen. -/
theorem bekannte_gefahr_verbietet_sofort :
    verbotenOhneBescheid .arztSagtNichtGeeignet .ja true = .ja ∧ verbotenOhneBescheid .arztSagtNichtGeeignet .ja false = .offen ∧ verbotenOhneBescheid .arztSagtNichtGeeignet .nein true = .offen ∧
    verbotenOhneBescheid .arztSagtGeeignet .nein true = .nein ∧ verbotenOhneBescheid .arztSagtGeeignet .ja true = .ja := by decide

/-- **Geeignet unter einer Bedingung:** Hat der Betrieb die Maßnahmen getroffen, greift das Verbot nicht. Fehlen sie, ist es offen. -/
theorem geeignet_unter_bedingung : verbotenBeiBedingung .ja = .nein ∧ verbotenBeiBedingung .nein = .offen := by decide

/-- **Absehbare Besserung:** Dann genügt eine neue Untersuchung mit „geeignet“. Findet sie früher statt als im Bescheid vorgesehen, ist das Ergebnis offen. -/
theorem besserung_neue_untersuchung_genuegt :
    let b : Nichteignung := ⟨⟨2027, 3, 1⟩, none, some ⟨2027, 9, 1⟩, some ⟨2027, 9, 10⟩, none⟩
    verboten b ⟨2027, 9, 9⟩ = .ja ∧ verboten b ⟨2027, 9, 10⟩ = .nein ∧ verboten { b with geeignetAm := none } ⟨2027, 12, 1⟩ = .ja ∧
    verboten { b with geeignetAm := some ⟨2027, 9, 1⟩ } ⟨2027, 9, 1⟩ = .nein ∧ verboten { b with geeignetAm := some ⟨2027, 8, 1⟩ } ⟨2027, 9, 10⟩ = .offen := by decide +kernel

/-- **Beschwerde:** Wer sich gegen „nicht geeignet“ beschwert, darf trotzdem vorerst nicht mit der Tätigkeit weitermachen. -/
theorem beschwerde_ohne_aufschub : beschwerdeSchiebtAuf .eignung = .nein ∧ beschwerdeSchiebtAuf .kuerzererAbstand = .nein ∧ beschwerdeSchiebtAuf .anderer = .offen := by decide

/-- **Früher wieder zur Untersuchung:** Das kann der Arzt oder das Arbeitsinspektorat verlangen. Hält das Arbeitsinspektorat es für unnötig, gilt wieder der übliche Abstand. -/
theorem kuerzerer_abstand :
    abstandMonate 24 none .nichtsGeaendert = 24 ∧ abstandMonate 24 (some 6) .nichtsGeaendert = 6 ∧ abstandMonate 24 none (.verkuerzt 12) = 12 ∧ abstandMonate 24 (some 6) .verkuerzungUnnoetig = 24 := by decide

/-- **Elektronischer Befund:** Kommt er am 15. März 2027 an, wird er mit Ende 2037 gelöscht. -/
theorem befund_nach_zehn_jahren_geloescht : geloeschtMitAblauf ⟨2027, 3, 15⟩ = ⟨2037, 12, 31⟩ := by decide +kernel

end AustrianLawLean.ASchG.UntersuchungBeurteilung
