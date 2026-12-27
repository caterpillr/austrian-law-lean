import AustrianLawLean.WaffG.GewehreKategorieC

/-!
# Alte Waffen nach den Reformen behalten (§ 58 WaffG)

Fassung: RIS, Waffengesetz 1996 (Gesetzesnummer `10006016`), geltende Fassung am 27. Dezember 2026. § 58 (`NOR40271965`) in Kraft ab 28. April 2026. § 57 (`NOR40119262`) in Kraft ab 1. Oktober 2012. § 58a (`NOR40239132`) in Kraft ab 1. Jänner 2022. § 59 (`NOR40211515`) in Kraft ab 1. Jänner 2019. § 60 (`NOR12066097`) in Kraft ab 1. Juli 1997. § 61 (`NOR40271963`), § 62 (`NOR40271964`) in Kraft ab 28. April 2026.

Seit 28. April 2026 gelten strengere Regeln. Wer davor schon Waffen hatte, für den gilt:

* **Gewehr der Kategorie C, vor dem 16. Oktober 2023 registriert:** Man darf es ohne Papier behalten, wenn man es rechtmäßig besaß und am 28. April 2026 mindestens 21 war oder eine gültige Jagdkarte hatte.
* **Damals unter 21, oder das erste Gewehr erst ab dem 16. Oktober 2023 registriert,** und ohne Papier oder Jagdkarte: Bis 28. April 2028 eine Waffenbesitzkarte beantragen oder das Gewehr einem Berechtigten geben. Weist die Behörde den Antrag ab, bleiben zwei Wochen ab Rechtskraft. Für getauschte Gewehre ist die Rechtslage offen, siehe „Befunde“.
* **Griffstück und andere Teile,** die erst seither als wesentliche Bestandteile zählen: Bis 28. April 2027 melden oder einem Berechtigten geben, Teile für Kategorie C registrieren lassen.
* **Unter 25 mit Waffenbesitzkarte oder Waffenpass:** Das Papier gilt weiter wie bisher.
* **Papier zwischen 1. Juni 2025 und 27. April 2026 beantragt** und keine Jagdkarte: Bis zur nächsten Überprüfung ein Gutachten bringen, sonst wird das Papier entzogen. Das gilt nicht, wenn man nur mehr Waffen auf ein bestehendes Papier wollte.

## Rechtsprechung

Gesucht in der Judikatur des OGH, des VwGH, des VfGH und der Landesverwaltungsgerichte nach §§ 57 und 58 WaffG. Zu den Regeln von 2026 gibt es noch keine Entscheidung.

* **VwGH Ra 2023/03/0066** (`ECLI:AT:VWGH:2023:RA2023030066.L05`): Wer große Magazine nicht binnen zwei Jahren gemeldet hat, bekommt für sie allein deshalb keine Bewilligung mehr, weil er sie behalten will. Den Besitz sichert »nur im Falle einer rechtzeitigen Meldung« die Übergangsregel. Auf den Grund der Versäumung kommt es nicht an.
* **VwGH Ro 2023/03/0028** (`ECLI:AT:VWGH:2024:RO2023030028.J03`): Auch bei rechtzeitiger Meldung muss der Besitzer verlässlich sein.
* **VwGH Ra 2023/03/0168** (Dokumentnummer `JWR_2023030168_20240313L01`): Waffenpässe und Waffenbesitzkarten aus der Zeit vor dem 1. Juli 1997 gelten weiter. Ein neues Dokument ist »weder erforderlich noch vorgesehen«, außer das alte wurde verloren, abgeliefert oder eingezogen.

## Befunde

* **Ein altes Gewehr deckt auch neuere** (`waffg_alt_gewehr_dauer`): Hat jemand ein Gewehr vor dem 16. Oktober 2023 registriert, darf er alle behalten, die am 28. April 2026 auf ihn registriert waren.
* **Neue Gewehre** darf man ihm ohne Papier nicht geben. Die Ausnahme erlaubt nur den Besitz der alten.
* **Lücke bei getauschten Gewehren** (`waffg_alt_luecke`): Jemand hat 2015 sein erstes Gewehr registriert, es später verkauft und erst 2024 das jetzige gekauft. Abs 31 passt nicht, weil er kein Gewehr mehr hat, das vor dem 16. Oktober 2023 registriert wurde. Abs 32 passt nicht, weil seine „erste Registrierung“ älter ist. Das betrifft nur, wer am 28. April 2026 mindestens 21 war und weder Papier noch Jagdkarte hatte; unter 21 gilt Abs 33. Nach dem Wortlaut erlaubt ihm keine Übergangsregel den Besitz, auch nicht bis 2028. Der Ausschussbericht (AB 204 BlgNR XXVIII. GP) sagt dagegen zu den Übergangsregeln: ‚Bis zum Ablauf dieser Frist ist der Besitz von Schusswaffen oder wesentlichen Bestandteilen, die bis zum Stichtag rechtmäßig erworben wurden, jedenfalls erlaubt.‘ Das Modell sagt `offen` und rechnet beide Lesarten (`Lesart`). Sicher ist er erst mit einem Papier oder wenn er das Gewehr einem Berechtigten gibt.
* **Zwei Fristen für dasselbe Teil** (`waffg_alt_teile`): Wer ein Griffstück für ein Gewehr der Kategorie C erst seit 2024 hat und kein Papier, muss es binnen einem Jahr registrieren lassen und binnen zwei Jahren die Waffenbesitzkarte beantragen.
* **Gesetz und Ausschussbericht widersprechen sich:** § 58 Abs 23 bis 28 gibt für Teile ein Jahr. Der Ausschussbericht (AB 204 BlgNR XXVIII. GP) spricht von einer ‚Meldefrist von zwei Jahren‘. Es gilt das Gesetz.
* **Verschiedene Wege ohne Papier** (`waffg_alt_teile_melden`): Beim Teil einer Pistole braucht man die Voraussetzungen für eine Waffenbesitzkarte. Beim Teil einer verbotenen Waffe nennt das Gesetz keine Voraussetzungen, erwähnt aber den Fall, dass die Behörde ablehnt. Woran sie das misst, ist offen.
* **Große Magazine:** Die Frist zur Meldung endete am 14. Dezember 2021 (`waffg_alt_2019`).

## Auslegung

* **„vor mehr als zwei Jahren vor Kundmachung“:** Die Novelle BGBl I 56/2025 wurde am 16. Oktober 2025 kundgemacht. Der Stichtag ist daher der 16. Oktober 2023; die Registrierung muss davor liegen.
* **Ablehnung:** Das Gesetz lässt nach der Rechtskraft zwei Wochen Zeit, auch wenn die zwei Jahre noch laufen. Das Modell rechnet so.
* **Fristende:** Das Modell zählt Kalenderjahre ab dem 28. April 2026, der letzte Tag gehört dazu.
* **Zuerst Verlässlichkeit?** Nach dem Ausschussbericht prüft die Behörde bei Teilen immer, ‚ob die jeweiligen Voraussetzungen vorliegen‘. § 58 Abs 25 kennt auch den Fall, dass dem Antrag nicht stattgegeben wird. Bei Teilen der Kategorie A ohne jedes Papier sagt das Modell deshalb `offen`.
* **Waffenverbot, § 11a und unter 18:** Diese Verbote gehen vor. Die Übergangsregeln setzen „rechtmäßig“ besessene Gewehre voraus.
* **Alte Karte, aber am 28. April 2026 noch keine Waffe** und unter 25: § 58 Abs 30 schützt nur, wer schon eine hatte. Ob man mit der Karte weiter kaufen darf, sagt er nicht; das Modell sagt `offen`.
* **Rechtzeitige Meldung nach der Reform 2018:** Bei verbotenen Waffen, Magazinen und umgebauten Vollautomaten verlangt das Modell auch Verlässlichkeit. Der Verwaltungsgerichtshof hat das für § 58 Abs 13 entschieden; für umgebaute Vollautomaten (Abs 14) ist es übertragen.
* **Versäumte Meldung nach der Reform 2018:** Nur bei verbotenen Waffen, Magazinen und umgebauten Vollautomaten hängt der erlaubte Besitz am Wortlaut nach von der Meldung ab. Bei Salutwaffen, deaktivierten Waffen, Rahmen und nachzuregistrierenden Waffen steht nur die Pflicht im Gesetz; das Modell sagt `offen`.

## Zeitlicher Bereich

* Das Modell gibt die Übergangsregeln der Reformen 2018 (in Kraft seit 14. Dezember 2019) und 2025 (in Kraft seit 28. April 2026, BGBl II 96/2026) wieder.

## Nicht modelliert

* Ältere Übergangsregeln, etwa zur ersten Registrierung bis 30. Juni 2014 und zu unbrauchbar gemachten Kriegswaffen. Für Altfälle können § 58 Abs 4, 17 und 19 noch eine Rolle spielen.
* Was in der Meldung stehen muss: Art, Kaliber, Marke, Type und Herstellungsnummer, Name und Anschrift.
* Der Anhang zur Waffenbesitzkarte, wenn der Platz nicht reicht.

@nicht-modelliert p57: Überleitung von Verboten und Dokumenten aus der Zeit vor 1997, Abs 3 im Kopf genannt
@nicht-modelliert p58/abs1: Verordnung über den Beginn der Registrierungspflicht
@nicht-modelliert p58/abs2: Nachregistrierung bis 30. Juni 2014
@nicht-modelliert p58/abs3: alte Schusswaffen der früheren Kategorie D, überholt durch Abs 15
@nicht-modelliert p58/abs4: Weitergeltung von Bewilligungen aus der Zeit vor Oktober 2012
@nicht-modelliert p58/abs5: vor 2012 unbrauchbar gemachte Schusswaffen
@nicht-modelliert p58/abs6: Kennzeichnung von unbrauchbar gemachtem Kriegsmaterial
@nicht-modelliert p58/abs7: Kennzeichnung von unbrauchbar gemachtem Kriegsmaterial
@nicht-modelliert p58/abs8: Kennzeichnung von unbrauchbar gemachtem Kriegsmaterial
@nicht-modelliert p58/abs9: Entschädigung für abgeliefertes Kriegsmaterial
@nicht-modelliert p58/abs10: Zuständigkeit für Waffenverbote aus der Zeit vor 2014
@nicht-modelliert p58/abs11: Strafbestimmungen für ältere Taten
@nicht-modelliert p58/abs12/satz2: Bewilligung nach der Meldung
@nicht-modelliert p58/abs12/satz3: Registrierung nach der Meldung
@nicht-modelliert p58/abs12/satz4: Kategorie vor dem Umbau
@nicht-modelliert p58/abs13/satz2: Form der Bewilligung
@nicht-modelliert p58/abs13/satz3: Form der Bewilligung
@nicht-modelliert p58/abs13/satz4: Einschränkung der alten Waffenbesitzkarte
@nicht-modelliert p58/abs14/satz2: Bewilligung auf Antrag
@nicht-modelliert p58/abs14/satz3: Abschrift an die Behörde
@nicht-modelliert p58/abs14/satz4: Einschränkung der alten Waffenbesitzkarte
@nicht-modelliert p58/abs16/satz2: Registrierung durch die Behörde
@nicht-modelliert p58/abs17: Bestandteile für Waffen, die 2019 verboten wurden
@nicht-modelliert p58/abs18/satz2: Meldung an den Verteidigungsminister
@nicht-modelliert p58/abs18/satz3: Bewilligung nach der Meldung
@nicht-modelliert p58/abs18/satz4: alte Frist zur Registrierung von Gehäusen der Kategorie C, wie Satz 1 abgelaufen
@nicht-modelliert p58/abs19: alte Bewilligungen für halbautomatische Karabiner
@nicht-modelliert p58/abs20: Inhalt der Meldung
@nicht-modelliert p58/abs21: Weitergeltung von Verordnungen
@nicht-modelliert p58/abs22: Wegfall der Beschränkung auf 9 mm
@nicht-modelliert p58/abs23/satz3: Form der Bewilligung für Kriegsmaterial
@nicht-modelliert p58/abs23/satz4: Ende der Zusatzbewilligung mit der Weitergabe
@nicht-modelliert p58/abs24/satz3: Form der Bewilligung für Kriegsmaterial
@nicht-modelliert p58/abs24/satz4: Ende der Zusatzbewilligung mit der Weitergabe
@nicht-modelliert p58/abs25/satz3: Ende der Zusatzbewilligung mit der Weitergabe
@nicht-modelliert p58/abs26/satz3: Zusatzbewilligung bei mehreren Teilen
@nicht-modelliert p58/abs26/satz4: Ende der Zusatzbewilligung mit der Weitergabe
@nicht-modelliert p58/abs27/satz1: Inhalt der Meldung, im Kopf genannt
@nicht-modelliert p58/abs27/satz3: Anhang zur Waffenbesitzkarte
@nicht-modelliert p58/abs38/satz3: Weitergabe an den Gutachter
@nicht-modelliert p58/abs38/satz4: Weitergabe an den Gutachter
@nicht-modelliert p58/abs38/satz5: Weitergabe an den Gutachter
@nicht-modelliert p58/abs38/satz6: Aufbewahrung der Daten
@nicht-modelliert p58/abs38/satz7: Berücksichtigung im Gutachten
@nicht-modelliert p58a: sprachliche Gleichbehandlung
@nicht-modelliert p59: Verhältnis zum Forstgesetz und zum Kriegsmaterialgesetz
@nicht-modelliert p60: Verweise auf andere Gesetze
@nicht-modelliert p61: zuständige Minister
@nicht-modelliert p62: Inkrafttreten, im Kopf der Module genannt

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 57–62 WaffG, VwGH Ra 2023/03/0066, Ro 2023/03/0028, Ra 2023/03/0168 | `waffg_alt_gewehr_dauer`, `waffg_alt_luecke`, `waffg_alt_gewehr_antrag`, `waffg_alt_gewehr_frist`, `waffg_alt_gewehr_verbot`, `waffg_alt_teile_melden`, `waffg_alt_teil_ab_frist`, `waffg_alt_teile`, `waffg_alt_unter25`, `waffg_alt_gutachten`, `waffg_alt_prangerstutzen`, `waffg_alt_2019`, `waffg_stellungsergebnis`

namespace AustrianLawLean.WaffG.AlteWaffenBehalten

open Grundlagen (Datum)
open Grundlagen.Fristende (rechtzeitigAvgOderArt5)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle
open Besitzverbot (Mensch erwachsen)
open GewehreKategorieC (Antragsstand inKraft)

/-- Kundmachung der Novelle BGBl I 56/2025. -/
def kundmachung : Datum := ⟨2025, 10, 16⟩

/-- Liegt der Tag mehr als zwei Jahre vor der Kundmachung? -/
def altGenug (tag : Datum) : Bool := Datum.lt (tag.plusJahre 2) kundmachung

/-! ### Gewehre der Kategorie C (§ 58 Abs 31 bis 33) -/

/-- Wer am 28. April 2026 rechtmäßig etwas der Kategorie C hatte. Alle Angaben beziehen sich auf diesen Tag. -/
structure Besitzer where
  alter : Nat
  jagdkarte : Bool
  /-- Waffenbesitzkarte, Waffenpass oder andere Bewilligung nach dem Waffengesetz. -/
  papier : Bool
  /-- Das Gewehr, um das es geht, war auf ihn registriert (Abs 31). Bei Teilen immer `true`; Abs 34 verlangt keine Registrierung. -/
  registriert : Bool
  /-- Bei Gewehren: älteste Registrierung unter den Gewehren der Kategorie C, die er noch hat. Bei Teilen: seit wann er das Teil glaubhaft besitzt. -/
  seit : Datum
  /-- Seine allererste Registrierung eines Gewehrs der Kategorie C, auch wenn er dieses nicht mehr hat (Abs 32). Bei Teilen gleich wie `seit`. -/
  ersteRegistrierung : Datum
  deriving DecidableEq, Repr

/-- Was für ihn gilt. -/
inductive Weg where
  /-- Er darf es auch ohne Papier auf Dauer behalten. -/
  | aufDauer
  /-- Er braucht nichts zu tun, solange Papier oder Jagdkarte gelten. -/
  | mitPapier
  /-- Bis 28. April 2028 Antrag stellen oder weitergeben. -/
  | antragOderWeitergeben
  /-- Weder Abs 31 noch Abs 32 passt, siehe „Befunde“ (Lücke). -/
  | ungeregelt
  deriving DecidableEq, Repr

/-- § 58 Abs 31 bis 36: Was gilt für ein Gewehr der Kategorie C oder ein Teil davon, das er am 28. April 2026 schon hatte?
    * @key p58/abs31
    * @key p58/abs32/satz1
    * @key p58/abs33/satz1
    * @key p58/abs34
    * @key p58/abs35/satz1
    * @key p58/abs36/satz1 -/
def Besitzer.weg (b : Besitzer) : Weg :=
  if (decide (21 ≤ b.alter) || b.jagdkarte) && b.registriert && altGenug b.seit then .aufDauer
  else if b.papier || b.jagdkarte then .mitPapier
  else if 21 ≤ b.alter && altGenug b.ersteRegistrierung then .ungeregelt
  else .antragOderWeitergeben

/-- Darf er es bis zum Ende der Frist und danach wegen eines Antrags noch haben? Nach einer Ablehnung bleiben zwei Wochen ab Rechtskraft.
    * @key p58/abs25/satz4
    * @key p58/abs25/satz5
    * @key p58/abs26/satz5
    * @key p58/abs26/satz6
    * @key p58/abs32/satz2
    * @key p58/abs32/satz3
    * @key p58/abs33/satz2
    * @key p58/abs33/satz3
    * @key p58/abs35/satz2
    * @key p58/abs35/satz3
    * @key p58/abs36/satz2
    * @key p58/abs36/satz3 -/
def inFristOderMitAntrag (fristende heute : Datum) : Option (Datum × Antragsstand) → Wertung
  | none => rechtzeitigAvgOderArt5 fristende heute
  | some (_, .bewilligt) => ja
  | some (am, .laeuft) => oder (rechtzeitigAvgOderArt5 fristende heute) (rechtzeitigAvgOderArt5 fristende am)
  | some (am, .abgewiesen rechtskraft) => und (rechtzeitigAvgOderArt5 fristende am) (rechtzeitigAvgOderArt5 (rechtskraft.plusTage 14) heute)

/-- § 58 Abs 31 bis 36: Darf er das alte Gewehr oder Teil heute noch haben? `m`: wie er heute dasteht. `papierHeute`: Papier oder Jagdkarte gilt heute. `antrag`: Tag und Stand seines Antrags.
    Endete Papier oder Jagdkarte seit dem 28. April 2026, gelten eigene Regeln, etwa `GewehreKategorieC.nochErlaubt`; dann ist es `offen`. Offen ist auch die Lücke zwischen Abs 31 und 32, siehe `Lesart.besitzInDerLuecke`. -/
def Besitzer.darfBehalten (b : Besitzer) (m : Mensch) (papierHeute : Bool) (heute : Datum) (antrag : Option (Datum × Antragsstand)) : Wertung :=
  und (nicht (m.verboten (.schusswaffe .c))) (if papierHeute then ja else match b.weg with
    | .aufDauer => ja
    | .mitPapier | .ungeregelt => offen
    | .antragOderWeitergeben => inFristOderMitAntrag (inKraft.plusJahre 2) heute antrag)

/-- Zwei Lesarten für die Lücke zwischen Abs 31 und 32. -/
inductive Lesart where
  /-- Keine Übergangsregel passt, also braucht er ein Papier (§ 34 Abs 1). -/
  | wortlaut
  /-- Der Besitz ist bis 28. April 2028 und während eines rechtzeitigen Antrags erlaubt wie nach Abs 32. -/
  | ausschussbericht
  deriving DecidableEq, Repr

/-- Darf er das getauschte Gewehr ohne Papier heute noch haben? -/
def Lesart.besitzInDerLuecke (l : Lesart) (heute : Datum) (antrag : Option (Datum × Antragsstand)) : Wertung := match l with
  | .wortlaut => nein
  | .ausschussbericht => inFristOderMitAntrag (inKraft.plusJahre 2) heute antrag

/-! ### Teile, die erst seit 2026 zählen (§ 58 Abs 23 bis 28) -/

/-- Wofür das Teil ist. -/
inductive Teil where
  /-- Für eine verbotene Schusswaffe. -/
  | verboten
  /-- Für Kriegsmaterial. -/
  | kriegsmaterial
  | kategorieB
  | kategorieC
  deriving DecidableEq, Repr

/-- Bei wem man sich meldet. -/
inductive Meldestelle where
  | waffenbehoerde
  | verteidigungsminister
  /-- Registrierung beim ermächtigten Waffenhändler. -/
  | haendler
  deriving DecidableEq, Repr

/-- § 58 Abs 23 bis 26 und 28: Wo meldet er das Teil?
    * @key p58/abs23/satz1
    * @key p58/abs24/satz1
    * @key p58/abs25/satz1
    * @key p58/abs26/satz1
    * @key p58/abs28/satz1 -/
def Teil.meldestelle : Teil → Meldestelle
  | .verboten | .kategorieB => .waffenbehoerde
  | .kriegsmaterial => .verteidigungsminister
  | .kategorieC => .haendler

/-- § 58 Abs 23 bis 28: Meldet er rechtzeitig? Ein Jahr ab dem 28. April 2026. Beim Händler genügt es, ihm die Daten nachweislich zu geben.
    * @key p58/abs28/satz2 -/
def teilRechtzeitig (gemeldet : Datum) : Wertung := rechtzeitigAvgOderArt5 (inKraft.plusJahre 1) gemeldet

/-- § 58 Abs 23 bis 26: Muss die Behörde ihm das gemeldete Teil bewilligen? `papier`: Er hat irgendeine Bewilligung nach dem Waffengesetz. `voraussetzungen`: Er erfüllt die Voraussetzungen für eine Waffenbesitzkarte; das Mindestalter zählt nicht. Teile für Kategorie C werden nur registriert, siehe `Besitzer.weg`.
    * @key p58/abs23/satz2
    * @key p58/abs24/satz2
    * @key p58/abs25/satz2
    * @key p58/abs26/satz2
    * @key p58/abs27/satz2 -/
def Teil.bewilligung (t : Teil) (papier : Bool) (voraussetzungen : Wertung) : Option Wertung := match t with
  | .kategorieC => none
  | .verboten | .kriegsmaterial => some (if papier then ja else oder voraussetzungen offen)
  | .kategorieB => some (if papier then ja else voraussetzungen)

/-- § 58 Abs 23 bis 26: Darf er das Teil für Kategorie A oder B heute noch haben? Bis zur Entscheidung ist der Besitz erlaubt. -/
def teilNochErlaubt (m : Mensch) (heute : Datum) (gemeldet : Option (Datum × Antragsstand)) : Wertung := und (nicht (m.verboten (.schusswaffe .b))) (inFristOderMitAntrag (inKraft.plusJahre 1) heute gemeldet)

/-! ### Papiere (§ 58 Abs 30 bis 30a, 38) -/

/-- § 58 Abs 30: Darf er mit seinem Papier für Kategorie A oder B weiter erwerben, besitzen und führen, obwohl er am 28. April 2026 noch nicht 25 war? Nur im Umfang des Papiers. `damalsRechtmaessigerBesitz`: Er hatte damals schon so eine Waffe; sonst sagt Abs 30 nichts.
    * @key p58/abs30 -/
def papierGiltWeiter (damalsRechtmaessigerBesitz imUmfangDesPapiers : Bool) : Wertung := und (ofBool imUmfangDesPapiers) (if damalsRechtmaessigerBesitz then ja else offen)

/-- § 58 Abs 30a Satz 1: Muss er bis zur nächsten Überprüfung ein Gutachten nachbringen? `nurMehrWaffen`: Er wollte nur mehr Schusswaffen auf einem Papier, das er schon hatte.
    * @key p58/abs30a/satz1 -/
def gutachtenNachbringen (beantragt : Datum) (nurMehrWaffen jagdkarte : Bool) : Bool := Datum.le ⟨2025, 6, 1⟩ beantragt && Datum.lt beantragt inKraft && !nurMehrWaffen && !jagdkarte

/-- § 58 Abs 30a Satz 2: Entzieht ihm die Behörde das Papier? `gutachten`: `none`, wenn bei der nächsten Überprüfung keines da ist, sonst ob es gut ausfiel.
    * @key p58/abs30a/satz2 -/
def papierEntzogen (mussNachbringen : Bool) (gutachten : Option Bool) : Bool := mussNachbringen && gutachten != some true

/-- § 58 Abs 38: Muss er beim Antrag die Ergebnisse der Stellung beim Bundesheer vorlegen? Das gilt für Anträge ab 1. November 2025, bis die Daten automatisch übermittelt werden. `kundgemacht`: dieser Tag laut Bundesgesetzblatt (§ 62 Abs 22a), `none`, solange es keine Kundmachung gibt. `geeignet`: Er weist nach, dass er für den Wehrdienst geeignet ist.
    * @key p58/abs38/satz1
    * @key p58/abs38/satz2 -/
def stellungsergebnisVorlegen (beantragt : Datum) (kundgemacht : Option Datum) (wehrpflichtig geeignet dienstGeleistet : Bool) : Bool :=
  Datum.le ⟨2025, 11, 1⟩ beantragt && (match kundgemacht with | none => true | some tag => Datum.lt beantragt tag) && wehrpflichtig && !geeignet && !dienstGeleistet

/-- § 58 Abs 37: Bis wann musste er einen Prangerstutzen weitergeben, wenn er am 28. April 2026 unter 18 war oder ein Waffenverbot hatte?
    * @key p58/abs37 -/
def prangerstutzenWeitergeben (alter : Nat) (waffenverbot : Bool) : Option Datum := if alter < 18 || waffenverbot then some (inKraft.plusMonate 6) else none

/-! ### Reform 2018 (§ 58 Abs 12 bis 18) -/

/-- Was jemand am 14. Dezember 2019 schon rechtmäßig hatte und melden oder registrieren lassen musste. -/
inductive Sache2019 where
  | salutwaffe
  /-- Großes Magazin oder halbautomatische Schusswaffe, die damals verboten wurde. -/
  | neuVerboten
  | umgebauterVollautomat
  /-- Schusswaffe, für die es bis dahin keine Registrierungspflicht gab, etwa eine alte Flinte. -/
  | nieRegistriert
  | deaktiviert
  | rahmenOderGehaeuse
  deriving DecidableEq, Repr

/-- § 58 Abs 12 bis 16 und 18: Durfte er sie nach dieser Übergangsregel behalten? `gemeldet`: Tag der Meldung oder Registrierung. `verlaesslich`: Verlässlichkeit nach § 8, nötig bei verbotenen Waffen und Magazinen.
    * @key p58/abs12/satz1
    * @key p58/abs13/satz1
    * @key p58/abs14/satz1
    * @key p58/abs15
    * @key p58/abs16/satz1
    * @key p58/abs18/satz1 -/
def Sache2019.behalten (s : Sache2019) (gemeldet : Option Datum) (verlaesslich : Wertung) : Wertung :=
  let rechtzeitig := match gemeldet with
    | none => nein
    | some tag => rechtzeitigAvgOderArt5 (Datum.plusJahre ⟨2019, 12, 14⟩ 2) tag
  match s with
  | .neuVerboten | .umgebauterVollautomat => und rechtzeitig verlaesslich
  | .salutwaffe | .nieRegistriert | .deaktiviert | .rahmenOderGehaeuse => oder rechtzeitig offen

/-! ### Sätze -/

/-- Eine Frau, am 28. April 2026 40 Jahre alt, ohne Papier und Jagdkarte, die ihr Gewehr 2015 registrieren ließ. -/
def besitzerinSeit2015 : Besitzer := { alter := 40, jagdkarte := false, papier := false, registriert := true, seit := ⟨2015, 5, 4⟩, ersteRegistrierung := ⟨2015, 5, 4⟩ }

/-- Dieselbe Frau, aber ihr erstes und einziges Gewehr ist erst seit 5. März 2024 registriert. -/
def besitzerinSeit2024 : Besitzer := { besitzerinSeit2015 with seit := ⟨2024, 3, 5⟩, ersteRegistrierung := ⟨2024, 3, 5⟩ }

/-- Befund: Wer sein Gewehr vor dem 16. Oktober 2023 registriert hat, darf es auch ohne Papier auf Dauer behalten, wenn er am 28. April 2026 mindestens 21 war oder eine gültige Jagdkarte hatte. -/
theorem waffg_alt_gewehr_dauer :
    besitzerinSeit2015.weg = .aufDauer ∧ { besitzerinSeit2015 with seit := ⟨2023, 10, 15⟩ }.weg = .aufDauer ∧ { besitzerinSeit2015 with seit := ⟨2023, 10, 16⟩, ersteRegistrierung := ⟨2023, 10, 16⟩ }.weg = .antragOderWeitergeben ∧ { besitzerinSeit2015 with alter := 21 }.weg = .aufDauer ∧
    { besitzerinSeit2015 with alter := 20 }.weg = .antragOderWeitergeben ∧ { besitzerinSeit2015 with alter := 20, jagdkarte := true }.weg = .aufDauer ∧ { besitzerinSeit2015 with alter := 20, papier := true }.weg = .mitPapier ∧
    { besitzerinSeit2015 with registriert := false }.weg = .ungeregelt ∧ { besitzerinSeit2015 with registriert := false, papier := true }.weg = .mitPapier ∧ { besitzerinSeit2015 with seit := ⟨2025, 1, 7⟩, jagdkarte := true }.weg = .mitPapier ∧ { besitzerinSeit2015 with seit := ⟨2025, 1, 7⟩, papier := true }.weg = .mitPapier := by
  decide

/-- Befund: Wer sein erstes Gewehr vor dem 16. Oktober 2023 registriert hat, es aber nicht mehr hat, fällt mit einem späteren Gewehr weder unter Abs 31 noch unter Abs 32. War er unter 21, gilt für ihn Abs 33. Nach dem Wortlaut darf er es ohne Papier gar nicht mehr haben, nach dem Ausschussbericht bis 28. April 2028. -/
theorem waffg_alt_luecke :
    { besitzerinSeit2024 with ersteRegistrierung := ⟨2015, 5, 4⟩ }.weg = .ungeregelt ∧ { besitzerinSeit2024 with ersteRegistrierung := ⟨2023, 10, 15⟩ }.weg = .ungeregelt ∧ { besitzerinSeit2024 with ersteRegistrierung := ⟨2023, 10, 16⟩ }.weg = .antragOderWeitergeben ∧
    { besitzerinSeit2024 with ersteRegistrierung := ⟨2015, 5, 4⟩, alter := 21 }.weg = .ungeregelt ∧ { besitzerinSeit2024 with ersteRegistrierung := ⟨2021, 5, 4⟩, alter := 20 }.weg = .antragOderWeitergeben ∧ { besitzerinSeit2024 with ersteRegistrierung := ⟨2015, 5, 4⟩, papier := true }.weg = .mitPapier ∧
    { besitzerinSeit2024 with ersteRegistrierung := ⟨2015, 5, 4⟩ }.darfBehalten erwachsen false ⟨2027, 1, 11⟩ none = offen ∧
    Lesart.wortlaut.besitzInDerLuecke ⟨2027, 1, 11⟩ none = nein ∧ Lesart.ausschussbericht.besitzInDerLuecke ⟨2028, 4, 28⟩ none = ja ∧ Lesart.ausschussbericht.besitzInDerLuecke ⟨2028, 4, 29⟩ none = nein ∧ Lesart.ausschussbericht.besitzInDerLuecke ⟨2029, 1, 8⟩ (some (⟨2028, 4, 28⟩, .laeuft)) = ja := by
  decide +kernel

/-- Befund: Wer das Gewehr später registriert hat und kein Papier hat, darf es bis 28. April 2028 behalten, danach nur mit rechtzeitigem Antrag. -/
theorem waffg_alt_gewehr_antrag :
    let b := besitzerinSeit2024
    b.darfBehalten erwachsen false ⟨2028, 4, 28⟩ none = ja ∧ b.darfBehalten erwachsen false ⟨2028, 4, 29⟩ none = nein ∧ b.darfBehalten erwachsen false ⟨2029, 1, 8⟩ (some (⟨2028, 4, 28⟩, .laeuft)) = ja ∧ b.darfBehalten erwachsen false ⟨2029, 1, 8⟩ (some (⟨2028, 5, 2⟩, .laeuft)) = nein ∧
    b.darfBehalten erwachsen false ⟨2029, 1, 8⟩ (some (⟨2028, 4, 28⟩, .bewilligt)) = ja ∧ b.darfBehalten erwachsen true ⟨2029, 1, 8⟩ none = ja ∧ besitzerinSeit2015.darfBehalten erwachsen false ⟨2040, 1, 9⟩ none = ja ∧
    { b with papier := true }.darfBehalten erwachsen false ⟨2029, 1, 8⟩ none = offen := by
  decide +kernel

/-- Befund: Weist die Behörde den Antrag ab, bleiben zwei Wochen ab Rechtskraft, auch wenn die zwei Jahre noch laufen. -/
theorem waffg_alt_gewehr_frist :
    inFristOderMitAntrag ⟨2028, 4, 28⟩ ⟨2027, 6, 15⟩ (some (⟨2027, 2, 1⟩, .abgewiesen ⟨2027, 6, 1⟩)) = ja ∧ inFristOderMitAntrag ⟨2028, 4, 28⟩ ⟨2027, 6, 16⟩ (some (⟨2027, 2, 1⟩, .abgewiesen ⟨2027, 6, 1⟩)) = nein ∧
    inFristOderMitAntrag ⟨2028, 4, 28⟩ ⟨2028, 9, 8⟩ (some (⟨2028, 5, 2⟩, .abgewiesen ⟨2028, 9, 1⟩)) = nein := by
  decide +kernel

/-- Befund: Ein Waffenverbot geht auch bei alten Gewehren vor. -/
theorem waffg_alt_gewehr_verbot :
    besitzerinSeit2015.darfBehalten { erwachsen with waffenverbot := true } false ⟨2027, 1, 11⟩ none = nein ∧ besitzerinSeit2015.darfBehalten { erwachsen with verbot11a := offen } false ⟨2027, 1, 11⟩ none = offen ∧
    teilNochErlaubt { erwachsen with waffenverbot := true } ⟨2027, 1, 11⟩ none = nein := by
  decide +kernel

/-- Befund: Wer schon ein Papier hat, bekommt das gemeldete Teil bewilligt. Ohne Papier braucht er für ein Teil einer Pistole die Voraussetzungen für eine Waffenbesitzkarte, aber nicht das Mindestalter. -/
theorem waffg_alt_teile_melden :
    Teil.verboten.bewilligung true nein = some ja ∧ Teil.kategorieB.bewilligung true nein = some ja ∧ Teil.kategorieB.bewilligung false ja = some ja ∧ Teil.kategorieB.bewilligung false nein = some nein ∧ Teil.verboten.bewilligung false nein = some offen ∧ Teil.kriegsmaterial.bewilligung false ja = some ja ∧ Teil.kategorieC.bewilligung true ja = none ∧
    Teil.verboten.meldestelle = .waffenbehoerde ∧ Teil.kategorieB.meldestelle = .waffenbehoerde ∧ Teil.kriegsmaterial.meldestelle = .verteidigungsminister ∧ Teil.kategorieC.meldestelle = .haendler := by
  decide

/-- Befund: Griffstücke und andere Teile, die erst seit 28. April 2026 zählen, sind bis 28. April 2027 zu melden oder weiterzugeben. Bis zur Entscheidung darf man sie behalten. -/
theorem waffg_alt_teil_ab_frist :
    teilRechtzeitig ⟨2027, 4, 28⟩ = ja ∧ teilRechtzeitig ⟨2027, 4, 29⟩ = nein ∧ teilNochErlaubt erwachsen ⟨2027, 4, 28⟩ none = ja ∧ teilNochErlaubt erwachsen ⟨2027, 4, 29⟩ none = nein ∧
    teilNochErlaubt erwachsen ⟨2027, 9, 1⟩ (some (⟨2027, 4, 28⟩, .laeuft)) = ja ∧ teilNochErlaubt erwachsen ⟨2027, 9, 1⟩ (some (⟨2027, 4, 29⟩, .laeuft)) = nein := by
  decide +kernel

/-- Befund: Wer ein Griffstück für Kategorie C erst seit 2024 hat und weder Papier noch Jagdkarte, muss es bis 28. April 2027 registrieren lassen und bis 28. April 2028 die Waffenbesitzkarte beantragen. -/
theorem waffg_alt_teile :
    let b := besitzerinSeit2024
    Teil.kategorieC.meldestelle = .haendler ∧ teilRechtzeitig ⟨2027, 5, 3⟩ = nein ∧ b.weg = .antragOderWeitergeben ∧ b.darfBehalten erwachsen false ⟨2027, 5, 3⟩ none = ja := by
  decide +kernel

/-- Befund: Hatte jemand unter 25 am 28. April 2026 schon ein Papier und die Waffe, gilt das Papier im bisherigen Umfang weiter. Hatte er nur das Papier, ist es offen. -/
theorem waffg_alt_unter25 :
    papierGiltWeiter true true = ja ∧ papierGiltWeiter true false = nein ∧ papierGiltWeiter false true = offen ∧ papierGiltWeiter false false = nein := by
  decide

/-- Befund: Wer zwischen 1. Juni 2025 und 27. April 2026 ein Papier beantragt hat, muss ein Gutachten nachbringen, außer er hat eine Jagdkarte. Sonst verliert er es. -/
theorem waffg_alt_gutachten :
    gutachtenNachbringen ⟨2025, 6, 1⟩ false false = true ∧ gutachtenNachbringen ⟨2025, 5, 31⟩ false false = false ∧ gutachtenNachbringen ⟨2026, 4, 27⟩ false false = true ∧ gutachtenNachbringen ⟨2026, 4, 28⟩ false false = false ∧
    gutachtenNachbringen ⟨2025, 9, 1⟩ true false = false ∧ gutachtenNachbringen ⟨2025, 9, 1⟩ false true = false ∧
    papierEntzogen true none = true ∧ papierEntzogen true (some false) = true ∧ papierEntzogen true (some true) = false ∧ papierEntzogen false none = false := by
  decide

/-- Befund: Wer am 28. April 2026 unter 18 war oder ein Waffenverbot hatte, musste einen Prangerstutzen bis 28. Oktober 2026 weitergeben. -/
theorem waffg_alt_prangerstutzen :
    prangerstutzenWeitergeben 17 false = some ⟨2026, 10, 28⟩ ∧ prangerstutzenWeitergeben 18 false = none ∧ prangerstutzenWeitergeben 40 true = some ⟨2026, 10, 28⟩ := by
  decide

/-- Befund: Große Magazine und Waffen, die am 14. Dezember 2019 verboten wurden, durfte nur behalten, wer sie bis 14. Dezember 2021 gemeldet hat und verlässlich ist. -/
theorem waffg_alt_2019 :
    Sache2019.neuVerboten.behalten (some ⟨2021, 12, 14⟩) ja = ja ∧ Sache2019.neuVerboten.behalten (some ⟨2021, 12, 14⟩) nein = nein ∧ Sache2019.neuVerboten.behalten (some ⟨2021, 12, 15⟩) ja = nein ∧ Sache2019.neuVerboten.behalten none ja = nein ∧ Sache2019.umgebauterVollautomat.behalten none ja = nein ∧ Sache2019.umgebauterVollautomat.behalten (some ⟨2021, 12, 14⟩) offen = offen ∧
    Sache2019.nieRegistriert.behalten none ja = offen ∧ Sache2019.nieRegistriert.behalten (some ⟨2021, 12, 14⟩) ja = ja ∧ Sache2019.salutwaffe.behalten none ja = offen ∧ Sache2019.deaktiviert.behalten none ja = offen ∧ Sache2019.rahmenOderGehaeuse.behalten none ja = offen := by
  decide +kernel

/-- Befund: Wer wehrpflichtig ist und weder Eignung noch geleisteten Dienst nachweist, muss beim Antrag die Ergebnisse der Stellung vorlegen. Das gilt seit 1. November 2025 und endet mit einer Kundmachung im Bundesgesetzblatt. -/
theorem waffg_stellungsergebnis :
    let f := stellungsergebnisVorlegen
    f ⟨2025, 11, 1⟩ none true false false = true ∧ f ⟨2025, 10, 31⟩ none true false false = false ∧ f ⟨2027, 1, 11⟩ (some ⟨2027, 1, 12⟩) true false false = true ∧ f ⟨2027, 1, 11⟩ (some ⟨2027, 1, 11⟩) true false false = false ∧
    f ⟨2027, 1, 11⟩ none true true false = false ∧ f ⟨2027, 1, 11⟩ none true false true = false ∧ f ⟨2027, 1, 11⟩ none false false false = false := by
  decide

end AustrianLawLean.WaffG.AlteWaffenBehalten
