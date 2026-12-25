import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# Tiroler Veranstaltungsgesetz 2003: Untersagung, Erlöschen und Entziehung (§§ 7, 9)

Fassung: RIS, Landesrecht konsolidiert, Gesetzesnummer 20000208; § 7 LTI40049904 (in Kraft seit 1. Jänner 2024), § 9 LTI40040248
(seit 1. Dezember 2017); abgerufen am 25. Dezember 2026. CC BY 4.0.

Wortlaut (RIS, Auszug):

§ 7 Abs 1 lit b: „die Veranstaltung nicht vor dem in der Anmeldung angegebenen Beginn mit Bescheid untersagt wird; die Untersagung
hat grundsätzlich bis spätestens vier Tage, sofern aber nach der Art der Veranstaltung oder aufgrund einer verspäteten Anmeldung eine
Beurteilung der Untersagungsvoraussetzungen nach Abs. 2 nicht vorher möglich ist, bis unmittelbar vor dem in der Anmeldung angegebenen
Beginn zu erfolgen.“

§ 7 Abs 2: „Die Behörde hat die Veranstaltung zu untersagen, wenn a) die Anmeldung nicht rechtzeitig eingelangt ist oder eine
unrichtige oder unvollständige Anmeldung nicht unverzüglich verbessert oder ergänzt wird, sofern das Vorliegen der Voraussetzungen
nach diesem Gesetz nicht hinreichend beurteilt werden kann, b) eine der Voraussetzungen nach § 3, § 5 Abs. 1 bis 3 oder § 6 Abs. 1
nicht vorliegt oder c) sie trotz eines Verbotes nach § 19 Abs. 1 oder entgegen einer zeitlichen Beschränkung nach § 20 durchgeführt
werden soll.“

§ 9 Abs 1 lit c: „bei ständigen Veranstaltungen, wenn die Berechtigung durch mehr als zwei Jahre nicht ausgeübt wird;“ lit h: „mit
der Insolvenz des Berechtigten oder wenn ein Antrag auf Eröffnung des Insolvenzverfahrens mangels eines hinreichenden Vermögens
abgewiesen oder aufgehoben wird.“

§ 9 Abs 2: „Die Berechtigung ist zu entziehen, wenn sich nachträglich einer der Untersagungsgründe herausstellt oder ein solcher
eintritt.“

§ 9 Abs 6 (Satzteil): „so ist der Auftrag dem Eigentümer des Grundstückes zu erteilen, wenn dieser der Durchführung der Veranstaltung
zugestimmt oder diese zumindest geduldet und ihm zumutbare Abwehrmaßnahmen unterlassen hat. Für seine Rechtsnachfolger gilt dies,
wenn sie von der Zustimmung bzw. Duldung Kenntnis hatten oder bei gehöriger Aufmerksamkeit haben mussten.“

## Geltungsbeginn

Jede Funktion nimmt den Tag (`stichtag`) und gibt vor dem Inkrafttreten der modellierten Fassung `none`. Die früheren Fassungen der
§§ 7 und 9 sind nicht gelesen. Das Übergangsrecht (§ 33 Abs 2 und 6: alte Bewilligungen bleiben aufrecht) ist nicht modelliert.

## Rechtsprechung

Gesucht am 25. Dezember 2026 im RIS (Norm ‚VeranstaltungsG Tir 2003 §7‘, LVwG-Entscheidungstexte: 3 Treffer; Rechtssätze VwGH).

* LVwG Tirol 20. 7. 2022, LVwG-2022/30/1696-5, ECLI:AT:LVWGTI:2022:LVwG.2022.30.1696.5: »Die Untersagung einer Veranstaltung wegen
  einer nicht rechtzeitigen Anmeldung nach § 7 Abs 2 lit a ist dann jedenfalls rechtmäßig auszusprechen, sofern das Vorliegen der
  Voraussetzung nach diesem Gesetz nicht (mehr) hinreichend beurteilt werden kann.« Die Untersagung einer eine Woche vor Beginn
  angemeldeten Sportveranstaltung wurde aufgehoben.
* LVwG Tirol 16. 2. 2015, LVwG-2014/26/3293-6, ECLI:AT:LVWGTI:2015:LVwG.2014.26.3293.6: Die vier Tage sind eine »„grundsätzliche“
  Frist«; die Untersagung bis unmittelbar vor Beginn ist nicht ausgeschlossen, wenn eine Beurteilung nicht früher möglich ist.
* LVwG Tirol 27. 9. 2017, LVwG-2017/26/2126-2, ECLI:AT:LVWGTI:2017:LVwG.2017.26.2126.2: Beschwerde gegen die Untersagung des
  weiteren Betriebs einer Paintball-Anlage (§ 7 Abs 2 lit b) abgewiesen. Die Untersagung eines laufenden Betriebs ist nicht
  modelliert.
* VwGH 30. 9. 2024, Ra 2023/02/0164, ECLI:AT:VWGH:2024:RA2023020164.L01: Nachbarn haben im Verfahren nach dem Gesetz von 2003 keine
  Parteistellung; nicht modelliert.

## Annahmen und Lesarten

1. **„sofern“ in § 7 Abs 2 lit a** gilt für beide Fälle, also auch für die verspätete Anmeldung (LVwG-2022/30/1696-5). Gegenlesart:
   nur für die unvollständige.
2. **Vier Tage:** Spätestens am vierten Tag vor dem Beginn (`beginn` minus 4). Fällt dieser Tag auf einen freien Tag, ist zwischen
   ihm und dem vorangehenden Werktag `offen` (`Grundlagen.Fristende.Fristfunktion.rueckwaertsBehoerde`, wie bei der Anmeldefrist). Am Tag des Beginns ist die Antwort `offen`, wenn die
   Beurteilung nicht früher möglich war (keine Uhrzeit im Modell), sonst `nein`.
3. **Nicht ausgeübt „durch mehr als zwei Jahre“:** Gerechnet vom letzten Tag der Ausübung; am zweiten Jahrestag sind es genau zwei
   Jahre, erloschen ist die Berechtigung am Tag danach. Die nie ausgeübte Berechtigung zählt vom Tag, den der Aufrufer angibt.

## Befunde

* **§ 7 Abs 2 lit b erfasst die juristische Person nicht mehr.** LGBl. Nr. 39/2025 hat in § 5 den Absatz über die Straßenmusik als
  Abs 3 eingefügt. Die Regel für Sitz und Geschäftsführer juristischer Personen (bis 23. Mai 2025 Abs 3, LTI40049901) steht seither
  in Abs 4. § 7 Abs 2 lit b nennt unverändert „§ 5 Abs. 1 bis 3“. Nach dem Wortlaut ist eine Anmeldung einer Gesellschaft mit nicht
  verlässlichem Geschäftsführer daher nicht nach lit b zu untersagen. Das Modell führt die fehlende Voraussetzung nach Abs 4 als
  eigene Eingabe und gibt dafür `offen`. Ebenso verweist § 5 Abs 5 noch auf „Abs. 3 lit. a“, den es nicht gibt.

## Nicht modelliert

* Befristung und Bedingungen der Berechtigung nach § 8 Abs 3: Sie kann auch ohne einen Fall des § 9 Abs 1 enden.
* § 7 Abs 1 lit a (Vollständigkeit) außer über die Eingaben zu Abs 2 lit a, Bescheinigung, Abs 3 (Beschränkung), Abs 4 (Hinterlegung).
* § 9 Abs 3 bis 5 (Zustellung, Feststellungsbescheid, Schutzmaßnahmen nach dem Erlöschen) und die Androhung der Entziehung.
* Die Ersatzansprüche des Grundeigentümers.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7, 9 Tiroler Veranstaltungsgesetz 2003 | `vier_tage_grenzen`, `beurteilbar_nie_grund_lit_a`, `staendige_zwei_jahre`

namespace AustrianLawLean.TirVAG.Untersagung

open AustrianLawLean.Grundlagen
open Grundlagen.Wertung
open Grundlagen.Fristende
open Wertung (ja nein offen)

/-- Inkrafttreten der modellierten Fassung des § 7. -/
def fassung7 : Datum := { jahr := 2024, monat := 1, tag := 1 }

/-- Inkrafttreten der modellierten Fassung des § 9. -/
def fassung9 : Datum := { jahr := 2017, monat := 12, tag := 1 }

/-- § 7 Abs 1 lit b: Ist ein Untersagungsbescheid, der am Tag `bescheid` ergeht, noch rechtzeitig? `nichtVorherMoeglich`: Nach der
Art der Veranstaltung oder wegen der verspäteten Anmeldung war die Beurteilung nicht früher möglich. -/
def untersagungRechtzeitig (beginn bescheid : Datum) (nichtVorherMoeglich : Wertung) : Option Wertung :=
  if Datum.le fassung7 bescheid then
    some (if Datum.lt beginn bescheid then .nein
      else if bescheid = beginn then Wertung.und .offen nichtVorherMoeglich
      else Wertung.oder
        ((Fristfunktion.rueckwaertsBehoerde.ende (argKalender .offen) (beginn.toTag - 4)).rechtzeitig bescheid.toTag)
        nichtVorherMoeglich)
  else none

/-- Die Tatsachen, nach denen § 7 Abs 2 fragt. -/
structure Anmeldung where
  rechtzeitig : Wertung
  /-- Eine unrichtige oder unvollständige Anmeldung, die nicht unverzüglich verbessert oder ergänzt wird. -/
  mangelUnbehoben : Wertung
  /-- Das Vorliegen der Voraussetzungen kann hinreichend beurteilt werden. -/
  beurteilbar : Wertung
  /-- Die Voraussetzungen nach § 3 liegen vor. -/
  grundsaetze : Wertung
  /-- Die Voraussetzungen nach § 5 Abs 1 bis 3 liegen vor. -/
  person : Wertung
  /-- Die Voraussetzungen für juristische Personen (§ 5 Abs 4, bis 23. Mai 2025 Abs 3) liegen vor; `ja`, wenn eine natürliche
  Person anmeldet. -/
  juristischePerson : Wertung
  /-- § 6 Abs 1: eine der drei Arten der Anmeldung. -/
  anmeldeart : Wertung
  verbotNach19 : Wertung
  gegenBeschraenkungNach20 : Wertung
  deriving Repr

/-- § 7 Abs 2 lit a (Annahme 1). -/
def grundLitA (a : Anmeldung) : Wertung :=
  Wertung.und (Wertung.oder (Wertung.nicht a.rechtzeitig) a.mangelUnbehoben) (Wertung.nicht a.beurteilbar)

/-- § 7 Abs 2 lit b: nur § 3, § 5 Abs 1 bis 3 und § 6 Abs 1. -/
def grundLitB (a : Anmeldung) : Wertung :=
  Wertung.nicht (Wertung.und a.grundsaetze (Wertung.und a.person a.anmeldeart))

/-- § 7 Abs 2 lit c. -/
def grundLitC (a : Anmeldung) : Wertung := Wertung.oder a.verbotNach19 a.gegenBeschraenkungNach20

/-- Inkrafttreten der Umnummerierung in § 5 (LGBl. Nr. 39/2025). -/
def umnummerierung5 : Datum := { jahr := 2025, monat := 5, tag := 24 }

/-- Die Voraussetzungen der juristischen Person. Bis 23. Mai 2025 standen sie in § 5 Abs 3 und waren von lit b erfasst. Seither nennt
lit b sie nicht (Befund): Fehlen sie, ist die Antwort `offen`. -/
def grundJuristisch (stichtag : Datum) (a : Anmeldung) : Wertung :=
  if Datum.lt stichtag umnummerierung5 then Wertung.nicht a.juristischePerson
  else if a.juristischePerson = .ja then .nein else .offen

/-- § 7 Abs 2: Muss die Behörde untersagen? -/
def mussUntersagen (stichtag : Datum) (a : Anmeldung) : Option Wertung :=
  if Datum.le fassung7 stichtag then
    some (Wertung.oder (grundLitA a) (Wertung.oder (grundLitB a) (Wertung.oder (grundLitC a) (grundJuristisch stichtag a))))
  else none

/-- § 9 Abs 1 lit a bis h: Ereignisse, die die Berechtigung erlöschen lassen. -/
inductive Ereignis where
  /-- lit a: Ende einer Einzelveranstaltung; lit b: Ablauf der Frist wiederkehrender Veranstaltungen. `ende` ist der letzte Tag. -/
  | einzelOderWiederkehrend (ende : Datum)
  /-- lit c: ständige Veranstaltung, zuletzt ausgeübt am Tag `zuletzt`. -/
  | staendig (zuletzt : Datum)
  /-- lit d, e, g: Tod, Untergang der juristischen Person, Verzicht. -/
  | todUntergangVerzicht (am : Datum)
  /-- lit f: Auflösung der eingetragenen Personengesellschaft ohne Liquidation, sonst Ende der Liquidation. -/
  | aufloesung (beendigung : Option Datum)
  /-- lit h: Insolvenz oder Abweisung oder Aufhebung mangels Vermögens. -/
  | insolvenz (am : Datum)
  deriving Repr

/-- § 9 Abs 1: Ist die Berechtigung am Tag `tag` nach diesem Ereignis erloschen (`nein`: nicht danach, § 8 Abs 3 bleibt)? Am Tag des Ereignisses selbst bleibt das Ende der Veranstaltung offen,
weil das Modell keine Uhrzeit kennt. -/
def erloschen (tag : Datum) : Ereignis → Option Wertung
  | .einzelOderWiederkehrend ende =>
    if Datum.le fassung9 tag then some (if Datum.lt ende tag then .ja else if tag = ende then .offen else .nein) else none
  | .staendig zuletzt =>
    if Datum.le fassung9 tag then some (Wertung.ofBool (Datum.lt (Datum.plusJahre zuletzt 2) tag)) else none
  | .todUntergangVerzicht am => if Datum.le fassung9 tag then some (Wertung.ofBool (Datum.le am tag)) else none
  | .aufloesung beendigung =>
    if Datum.le fassung9 tag then
      some (match beendigung with | none => .nein | some b => Wertung.ofBool (Datum.le b tag))
    else none
  | .insolvenz am => if Datum.le fassung9 tag then some (Wertung.ofBool (Datum.le am tag)) else none

/-- § 9 Abs 2: Zu entziehen ist, wenn sich ein Untersagungsgrund nachträglich herausstellt oder eintritt. -/
def zuEntziehen (stichtag : Datum) (herausgestellt eingetreten : Wertung) : Option Wertung :=
  if Datum.le fassung9 stichtag then some (Wertung.oder herausgestellt eingetreten) else none

/-- § 9 Abs 6: Geht der Auftrag nach dem Erlöschen an den Grundeigentümer? `ausfall`: Der frühere Berechtigte ist nicht oder nur mit
unverhältnismäßigem Aufwand feststellbar, rechtlich nicht imstande oder kann sonst nicht beauftragt werden. -/
def auftragAnEigentuemer (stichtag : Datum) (ausfall zugestimmt geduldet abwehrUnterlassen rechtsnachfolger kannteOderMusste : Wertung) :
    Option Wertung :=
  if Datum.le fassung9 stichtag then
    some (Wertung.und ausfall (Wertung.und (Wertung.oder zugestimmt (Wertung.und geduldet abwehrUnterlassen))
      (Wertung.oder (Wertung.nicht rechtsnachfolger) kannteOderMusste)))
  else none

/-- Der Beginn der Beispielveranstaltung: Dienstag, 15. Juni 2027. -/
def beispielBeginn : Datum := { jahr := 2027, monat := 6, tag := 15 }

/-- § 7 Abs 1 lit b: Ein Bescheid nach dem angegebenen Beginn wahrt diese Frist nie. Über die Untersagung des weiteren Betriebs sagt
der Satz nichts. -/
theorem nie_nach_beginn (beginn bescheid : Datum) (w : Wertung) (hf : Datum.le fassung7 bescheid = true)
    (h : Datum.lt beginn bescheid = true) : untersagungRechtzeitig beginn bescheid w = some .nein := by
  simp [untersagungRechtzeitig, hf, h]

example : untersagungRechtzeitig beispielBeginn { jahr := 2027, monat := 6, tag := 16 } .ja = some .nein :=
  nie_nach_beginn _ _ _ (by decide +kernel) (by decide +kernel)

/-- Die vier Tage: Freitag, 11. Juni, ist der vierte Tag vor dem 15. Juni. Bis dahin ja, danach nur, wenn die Beurteilung nicht früher
möglich war; am Tag des Beginns selbst dann offen, sonst nein. -/
theorem vier_tage_grenzen :
    untersagungRechtzeitig beispielBeginn { jahr := 2027, monat := 6, tag := 11 } .nein = some .ja ∧
    untersagungRechtzeitig beispielBeginn { jahr := 2027, monat := 6, tag := 12 } .nein = some .nein ∧
    untersagungRechtzeitig beispielBeginn { jahr := 2027, monat := 6, tag := 14 } .ja = some .ja ∧
    untersagungRechtzeitig beispielBeginn { jahr := 2027, monat := 6, tag := 14 } .offen = some .offen ∧
    untersagungRechtzeitig beispielBeginn beispielBeginn .ja = some .offen ∧
    untersagungRechtzeitig beispielBeginn beispielBeginn .nein = some .nein ∧
    untersagungRechtzeitig { jahr := 2027, monat := 6, tag := 17 } { jahr := 2027, monat := 6, tag := 12 } .nein = some .offen ∧
    untersagungRechtzeitig beispielBeginn { jahr := 2023, monat := 12, tag := 31 } .ja = none := by
  decide +kernel

/-- Eine rechtzeitige, vollständige Anmeldung ohne Untersagungsgrund. -/
def musterAnmeldung : Anmeldung :=
  { rechtzeitig := .ja, mangelUnbehoben := .nein, beurteilbar := .ja, grundsaetze := .ja, person := .ja, juristischePerson := .ja,
    anmeldeart := .ja, verbotNach19 := .nein, gegenBeschraenkungNach20 := .nein }

/-- § 7 Abs 2 lit a in der Lesart des LVwG: Ist die Anmeldung beurteilbar, begründet auch die Verspätung nichts. -/
theorem beurteilbar_nie_grund_lit_a (a : Anmeldung) (h : a.beurteilbar = .ja) : grundLitA a = .nein := by
  unfold grundLitA
  rw [h]
  cases a.rechtzeitig <;> cases a.mangelUnbehoben <;> rfl

example : grundLitA { musterAnmeldung with rechtzeitig := .nein } = .nein := beurteilbar_nie_grund_lit_a _ rfl

/-- § 7 Abs 2 an Beispielen: jede Ziffer für sich, und der Verweis, der die juristische Person nicht mehr trifft. -/
theorem untersagen_beispiele :
    mussUntersagen beispielBeginn musterAnmeldung = some .nein ∧
    mussUntersagen beispielBeginn { musterAnmeldung with rechtzeitig := .nein } = some .nein ∧
    mussUntersagen beispielBeginn { musterAnmeldung with rechtzeitig := .nein, beurteilbar := .nein } = some .ja ∧
    mussUntersagen beispielBeginn { musterAnmeldung with mangelUnbehoben := .ja, beurteilbar := .nein } = some .ja ∧
    mussUntersagen beispielBeginn { musterAnmeldung with beurteilbar := .nein } = some .nein ∧
    mussUntersagen beispielBeginn { musterAnmeldung with grundsaetze := .nein } = some .ja ∧
    mussUntersagen beispielBeginn { musterAnmeldung with person := .nein } = some .ja ∧
    mussUntersagen beispielBeginn { musterAnmeldung with anmeldeart := .nein } = some .ja ∧
    mussUntersagen beispielBeginn { musterAnmeldung with verbotNach19 := .ja } = some .ja ∧
    mussUntersagen beispielBeginn { musterAnmeldung with gegenBeschraenkungNach20 := .ja } = some .ja ∧
    mussUntersagen beispielBeginn { musterAnmeldung with juristischePerson := .nein } = some .offen ∧
    mussUntersagen { jahr := 2025, monat := 5, tag := 24 } { musterAnmeldung with juristischePerson := .nein } = some .offen ∧
    mussUntersagen { jahr := 2025, monat := 5, tag := 23 } { musterAnmeldung with juristischePerson := .nein } = some .ja ∧
    mussUntersagen { jahr := 2025, monat := 5, tag := 23 } musterAnmeldung = some .nein ∧
    mussUntersagen { jahr := 2023, monat := 12, tag := 31 } musterAnmeldung = none := by
  decide +kernel

/-- § 9 Abs 1 lit c: Am zweiten Jahrestag der letzten Ausübung besteht die Berechtigung noch, am Tag danach nicht mehr. -/
theorem staendige_zwei_jahre :
    erloschen { jahr := 2027, monat := 6, tag := 15 } (.staendig { jahr := 2025, monat := 6, tag := 15 }) = some .nein ∧
    erloschen { jahr := 2027, monat := 6, tag := 16 } (.staendig { jahr := 2025, monat := 6, tag := 15 }) = some .ja ∧
    erloschen { jahr := 2026, monat := 2, tag := 28 } (.staendig { jahr := 2024, monat := 2, tag := 29 }) = some .nein ∧
    erloschen { jahr := 2026, monat := 3, tag := 1 } (.staendig { jahr := 2024, monat := 2, tag := 29 }) = some .ja := by
  decide +kernel

/-- Die übrigen Erlöschensgründe an Beispielen; eine Auflösung mit laufender Liquidation lässt die Berechtigung noch bestehen. -/
theorem tirol_erloeschen_beispiele :
    erloschen beispielBeginn (.einzelOderWiederkehrend { jahr := 2027, monat := 6, tag := 14 }) = some .ja ∧
    erloschen beispielBeginn (.einzelOderWiederkehrend beispielBeginn) = some .offen ∧
    erloschen beispielBeginn (.einzelOderWiederkehrend { jahr := 2027, monat := 6, tag := 16 }) = some .nein ∧
    erloschen beispielBeginn (.todUntergangVerzicht beispielBeginn) = some .ja ∧
    erloschen beispielBeginn (.aufloesung none) = some .nein ∧
    erloschen beispielBeginn (.aufloesung (some beispielBeginn)) = some .ja ∧
    erloschen beispielBeginn (.insolvenz { jahr := 2027, monat := 6, tag := 16 }) = some .nein ∧
    erloschen beispielBeginn (.insolvenz beispielBeginn) = some .ja ∧
    erloschen { jahr := 2017, monat := 11, tag := 30 } (.insolvenz { jahr := 2017, monat := 11, tag := 1 }) = none := by
  decide +kernel

/-- § 9 Abs 2 und 6 an Beispielen. -/
theorem entziehung_und_eigentuemer :
    zuEntziehen beispielBeginn .ja .nein = some .ja ∧
    zuEntziehen beispielBeginn .nein .ja = some .ja ∧
    zuEntziehen beispielBeginn .nein .nein = some .nein ∧
    auftragAnEigentuemer beispielBeginn .ja .ja .nein .nein .nein .nein = some .ja ∧
    auftragAnEigentuemer beispielBeginn .ja .nein .ja .ja .nein .nein = some .ja ∧
    auftragAnEigentuemer beispielBeginn .ja .nein .ja .nein .nein .nein = some .nein ∧
    auftragAnEigentuemer beispielBeginn .nein .ja .nein .nein .nein .nein = some .nein ∧
    auftragAnEigentuemer beispielBeginn .ja .ja .nein .nein .ja .nein = some .nein ∧
    auftragAnEigentuemer beispielBeginn .ja .ja .nein .nein .ja .ja = some .ja := by
  decide +kernel

end AustrianLawLean.TirVAG.Untersagung
