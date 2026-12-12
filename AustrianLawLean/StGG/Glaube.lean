import AustrianLawLean.EMRK.Religionsfreiheit
import AustrianLawLean.RelKEG.Kindererziehung

/-!
# Glaubens- und Gewissensfreiheit (Art 14 StGG)

Art 14 StGG gewährleistet jedermann die „volle Glaubens- und Gewissensfreiheit“ und schützt davor, zu einer kirchlichen Handlung oder
zur Teilnahme an einer kirchlichen Feierlichkeit gezwungen zu werden. Das Modul verbindet Art 14 mit der Eingriffsprüfung nach
Art 9 EMRK (`EMRK/Religionsfreiheit.lean`) und rechnet Satz 3 („Niemand kann zu einer kirchlichen Handlung … gezwungen werden“)
mit dem Parameter „Gewalt eines Anderen“. Die Zählung folgt dem RIS-Wortlaut: Art 14 ist dort **nicht** in Absätze gegliedert; der VfGH
zählt die Sätze als Absätze (G4/2020: „Art14 Abs2“; B44/26: „Art. 14 Abs. 3 StGG“). Das Modul nennt „Satz n“.

Fassung: RIS, 11. Dezember 2026, CC BY 4.0. Staatsgrundgesetz über die allgemeinen Rechte der Staatsbürger, RGBl. Nr. 142/1867, Art 14
(`NOR12000054`).

Zitate:
* **Art 14 StGG Satz 1:** „Die volle Glaubens- und Gewissensfreiheit ist Jedermann gewährleistet.“
* **Art 14 StGG Satz 2:** „Der Genuß der bürgerlichen und politischen Rechte ist von dem Religionsbekenntnisse unabhängig; doch darf den
  staatsbürgerlichen Pflichten durch das Religionsbekenntniß kein Abbruch geschehen.“
* **Art 14 StGG Satz 3:** „Niemand kann zu einer kirchlichen Handlung oder zur Theilnahme an einer kirchlichen Feierlichkeit gezwungen
  werden, in sofern er nicht der nach dem Gesetze hiezu berechtigten Gewalt eines Anderen untersteht.“

Quelle der Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Alle Zitate sind aus dem RIS gelesen (Abfrage `ris.py judikatur "StGG Art14" --gericht Vfgh`; der OGH-Rechtssatz RS0048112 steht nicht in
dieser Liste und nicht in der Liste zu `RelKEG`, sondern kam über eine Volltextsuche: `ris.py judikatur --suchworte "religionsmündigen
Kindern Religionsfrage gesetzliche Vertretung"`).

* **Negative Religionsfreiheit, Zwang zu religiösen Handlungen.** VfGH B1168/2012 (27. 11. 2013, ECLI:AT:VFGH:2013:B1168.2012):
  „Art9 EMRK und Art14 StGG schützen nicht nur die (aktive) Religionsausübung, sondern umfassen auch das Recht, keiner Religion
  anzugehören und insbesondere nicht zu religiösen Handlungen bzw zur Teilnahme an diesen gezwungen zu werden.“ Ebenso VfGH G287/09
  (9. 3. 2011, ECLI:AT:VFGH:2011:G287.2009): „Nicht nur (aktive) Religionsausübung durch Art9 EMRK und Art14 StGG geschützt, sondern
  auch Schutz vor Zwang zu religiösen Handlungen bzw zur Teilnahme an diesen.“
* **Zusammenspiel mit Art 9 Abs 2 EMRK.** VfGH G287/09: „Ergänzung des Art14 StGG durch Art63 Abs2 StV St Germain; harmonisierende
  Interpretation von Art9 Abs2 EMRK (materieller Gesetzesvorbehalt) und Art63 Abs2 StV St Germain; Konkretisierung des letzteren durch
  Art9 Abs2 EMRK“. Das „letztere“ ist Art 63 Abs 2 StV St Germain, nicht Art 14 StGG.
* **Nur religiöse Fragen (ältere Rechtssätze).** VfGH B460/86 (28. 11. 1986, ECLI:AT:VFGH:1986:B460.1986): „das Recht auf Glaubens- und
  Gewissensfreiheit nach Art14 StGG bezieht sich nur auf religiöse Fragen“. VfGH B161/58 (12. 3. 1959, ECLI:AT:VFGH:1959:B161.1959): „Aus
  dem Zusammenhang der Bestimmungen der Art. 14 bis 16 StGG ergibt sich, daß die Glaubensfreiheit und Gewissensfreiheit lediglich die
  religiöse Sphäre betrifft, nicht aber auch das Bekenntnis zu einer Sprachengruppe oder zu einer Volkstumsgruppe.“ Beide sind alt; ob sie
  heute noch so gelten, wurde nicht geprüft.
* **Höchstpersönliches Recht.** VfGH B41/31 (23. 6. 1931, ECLI:AT:VFGH:1931:B41.1931): Das Recht „stellt sich als höchst persönliches
  Recht, als ausschließliches Individualrecht dar“; der einzelne Bewohner wird „ohne Rücksicht auf die Staatsbürgerschaft“ berechtigt;
  „Eine juristische Person kann aus Art. 14 StGG niemals irgendwelche verfassungsgesetzlich gewährleisteten Rechte ableiten.“ (alt)
* **Religionsmündige Kinder.** OGH RS0048112 (`ECLI:AT:OGH0002:1986:RS0048112`, zu § 5 RelKEG): „Bei religionsmündigen Kindern gibt es in der
  Religionsfrage keine gesetzliche Vertretung mehr.“

## Befunde

* **Schutzbereich enger als bei Art 9 EMRK (`schutzbereichStGG`):** Nach den älteren Rechtssätzen (B460/86, B161/58) betrifft Art 14 nur
  religiöse Fragen; Art 9 EMRK nennt auch die Weltanschauung. Ist nur eine Weltanschauung betroffen, ist der Schutzbereich nach Art 14
  im Modell **offen**, nicht „nein“ (`weltanschauung_stgg_offen`): Das Modell stützt sich nicht auf Rechtssätze von 1959 und 1986, um
  „nicht betroffen“ zu sagen.
* **Doppelprüfung (`pruefeBeide`):** Art 14 StGG gilt für „Jedermann“, es braucht keine Staatsbürgerschaft (anders als Art 12 StGG,
  `StGG/Art12.lean`). Die Schranken für Art 14 nimmt das Modell aus Art 9 Abs 2 EMRK. Das ist ein **Schluss** aus G287/09, kein
  Wortlaut von Art 14: Der Rechtssatz sieht Art 14 StGG durch Art 63 Abs 2 StV St Germain ergänzt und dessen Schranken durch Art 9 Abs 2
  EMRK „konkretisiert“; Art 14 StGG hat selbst keine Schrankenklausel.
* **Satz 3 (`satz3`):** Zwang zu einer kirchlichen Handlung ist unzulässig (`unzulaessig`), wenn eine kirchliche Handlung gemeint ist
  und der Betroffene nicht der Gewalt eines Anderen untersteht. Untersteht er ihr, greift die Ausnahme (`ausnahmeGreift`), das heißt nicht,
  dass der Zwang damit zulässig ist (andere Schranken, etwa aus Art 9 EMRK, bleiben). Was „kirchliche Handlung“ ist und wer „berechtigte
  Gewalt“ hat, sind Wertungen (Voreinstellung `offen`).
* **Religionsmündige Kinder (`gewaltInReligionsfrage`):** Ab dem vollendeten 14. Lebensjahr hat das Kind in der Religionsfrage keine
  gesetzliche Vertretung (RS0048112); das Modell leitet daraus ab, dass es insoweit keiner „berechtigten Gewalt eines Anderen“ untersteht.
  Das ist ein **Schluss** (Auslegung des Modells): Der Rechtssatz spricht von der Vertretung, Satz 3 von der Gewalt eines Anderen. Davor
  ist die Wertung `offen`: Das Gesetz (RelKEG) lässt die Eltern bestimmen, den Zwang zur kirchlichen Handlung deckt das nicht ohne
  Weiteres ab (RS0133347 schützt auch die Religionsfreiheit des unmündigen Kindes). **Für Erwachsene** (`alter` ≥ 14 schließt sie ein)
  trägt RS0048112 nichts (er betrifft Kinder): Hier ist `nein` die **Annahme des Modells**, dass keine andere berechtigte Gewalt besteht;
  Anstalts-, Dienst- oder Wehrgewalt (Strafvollzug, Bundesheer) sind nicht modelliert, der Parameter fehlt.
* **`nichtErfasst` ist nicht „erlaubt“ (`satz3_nicht_erlaubt`):** Der Ausgang sagt nur, dass Satz 3 nicht einschlägig ist.

## Nicht modelliert

* Satz 2 (Unabhängigkeit der bürgerlichen und politischen Rechte vom Religionsbekenntnis, Vorbehalt der staatsbürgerlichen Pflichten): Die
  Gleichheitsaussage liegt im Gleichheitssatz (AP 191); der Pflichtvorbehalt verlangt Auslegung und wird nicht gerechnet.
* Was „Religion“, „Glaube“ und „Gewissen“ ist (Wertung des Aufrufers), das Verhältnis zu Art 63 Abs 2 StV St Germain (Art 15 und 16
  StGG: `StGG/Religionsgemeinschaften.lean`), die Befreiung vom Wehrdienst und der Zivildienst (Gewissensgründe nach § 2 Abs 1 ZDG sind eine
  eigene Verfassungsbestimmung), die Rechtsprechung des EGMR.
* Das Neutralitätsgebot des Staates und die Frage, ob und wie der Staat ein religiöses Symbol anbringen darf (VfGH G287/09 zum Kreuz im
  Kindergarten: keine Aussage des Modells), das Kopftuchverbot im Schulrecht (AP 196 Lauf B).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StGG.Glaube

open Grundlagen.Wertung EMRK.Eingriff EMRK.Religionsfreiheit RelKEG.Kindererziehung

/-! ## Satz 1: Glaubens- und Gewissensfreiheit -/

/-- Der Schutzbereich von Art 14 StGG Satz 1: nach den älteren Rechtssätzen (B460/86, B161/58) nur religiöse Fragen. Ist nur eine
    Weltanschauung betroffen (`religion` `nein`, `weltanschauung` `ja`), bleibt der Schutzbereich **offen** (nicht `nein`), weil das Modell
    sich nicht auf Rechtssätze von 1959 und 1986 stützt, um „nicht betroffen“ zu sagen. Sind beide `nein`, ist er `nein`. -/
def schutzbereichStGG (l : Lebensbereich) : Wertung :=
  Wertung.oder l.religion (Wertung.und l.weltanschauung .offen)

/-- Der Sachverhalt nach Art 14 StGG: Schutzbereich nach `schutzbereichStGG`, Schranken wie Art 9 Abs 2 EMRK. -/
def sachverhaltStGG (l : Lebensbereich) (eingriff : Bool) (grundlage : Wertung) (ziel : Option Art9Ziel)
    (zielVerfolgt verhaeltnismaessig : Wertung) : Sachverhalt Art9Ziel :=
  { schutzbereich := schutzbereichStGG l, eingriff := Wertung.ofBool eingriff, gesetzlicheGrundlage := grundlage, ziel := ziel,
    zielVerfolgt := zielVerfolgt, verhaeltnismaessig := verhaeltnismaessig }

/-- Das Ergebnis beider Prüfungen. -/
structure Doppelpruefung where
  /-- Art 9 EMRK („Jedermann“). -/
  emrk : Ergebnis
  /-- Art 14 StGG Satz 1 („Jedermann“), Schranken aus Art 9 Abs 2 EMRK (G287/09). -/
  stgg : Ergebnis
  deriving DecidableEq, Repr

/-- Prüfung nach Art 9 EMRK und Art 14 StGG für denselben Eingriff. -/
def pruefeBeide (l : Lebensbereich) (eingriff : Bool) (grundlage : Wertung) (ziel : Option Art9Ziel)
    (zielVerfolgt verhaeltnismaessig : Wertung) : Doppelpruefung :=
  { emrk := pruefeArt9 (sachverhalt l eingriff grundlage ziel zielVerfolgt verhaeltnismaessig),
    stgg := pruefe art9 (sachverhaltStGG l eingriff grundlage ziel zielVerfolgt verhaeltnismaessig) }

/-- Bei einer Religion sind beide Schutzbereiche `ja`, gleich wie die Weltanschauung steht (ausgewiesen). -/
theorem religion_beide_ja (w : Wertung) :
    (schutzbereichStGG { religion := .ja, weltanschauung := w }) = .ja ∧
    (Lebensbereich.schutzbereich { religion := .ja, weltanschauung := w }) = .ja := by
  cases w <;> exact ⟨rfl, rfl⟩

/-- Nur eine Weltanschauung: Art 9 EMRK ist betroffen (`ja`), Art 14 StGG bleibt offen (nicht `nein`). -/
theorem weltanschauung_stgg_offen :
    (Lebensbereich.schutzbereich { religion := .nein, weltanschauung := .ja }) = .ja ∧
    (schutzbereichStGG { religion := .nein, weltanschauung := .ja }) = .offen := by
  decide

/-- Weder Religion noch Weltanschauung: beide Schutzbereiche `nein` (Art 14 StGG und Art 9 EMRK nicht betroffen). -/
theorem beides_nein_nicht_betroffen :
    pruefeBeide { religion := .nein, weltanschauung := .nein } true .ja (some .gesundheit) .ja .ja =
      ⟨.nichtBetroffen, .nichtBetroffen⟩ := by
  decide

/-- Der Unterschied am Beispiel: Bei einer reinen Weltanschauung ist die Sache nach Art 9 EMRK gerechtfertigt, nach Art 14 StGG offen
    an der Auslegung des Schutzbereichs. -/
theorem weltanschauung_unterschied :
    pruefeBeide { religion := .nein, weltanschauung := .ja } true .ja (some .gesundheit) .ja .ja =
      ⟨.gerechtfertigt, .offen .schutzbereich⟩ := by
  decide

/-- Bei einer Religion mit entschiedenen Wertungen ist das Ergebnis nach beiden gleich (gerechtfertigt). -/
theorem religion_beide_gerechtfertigt :
    pruefeBeide { religion := .ja } true .ja (some .oeffentlicheOrdnung) .ja .ja = ⟨.gerechtfertigt, .gerechtfertigt⟩ := by
  decide

/-- Beide Prüfungen sind ohne Staatsbürgerschaft möglich: Der Personenkreis „Jedermann“ ist im Modell kein Parameter
    (ausgewiesen: `pruefeBeide` hat keinen Staatsbürger-Parameter, anders als `StGG.Art12.pruefeBeide`). -/
theorem jedermann (l : Lebensbereich) (e : Bool) (g : Wertung) (z : Option Art9Ziel) (a b : Wertung) :
    (pruefeBeide l e g z a b).emrk = pruefeArt9 (sachverhalt l e g z a b) := rfl

/-- Fehlt die gesetzliche Grundlage und steht der Schutzbereich nach beiden fest (Religion), ist der Eingriff nach beiden verletzt. -/
theorem ohne_grundlage_beide_verletzt (z : Option Art9Ziel) (a b : Wertung) :
    pruefeBeide { religion := .ja } true .nein z a b = ⟨.verletzt .keineGesetzlicheGrundlage, .verletzt .keineGesetzlicheGrundlage⟩ := by
  have h1 : pruefeArt9 (sachverhalt { religion := .ja } true .nein z a b) = .verletzt .keineGesetzlicheGrundlage :=
    ohne_grundlage_verletzt art9 _ rfl rfl rfl
  have h2 : pruefe art9 (sachverhaltStGG { religion := .ja } true .nein z a b) = .verletzt .keineGesetzlicheGrundlage :=
    ohne_grundlage_verletzt art9 _ rfl rfl rfl
  simp only [pruefeBeide, h1, h2]

/-! ## Satz 3: Kein Zwang zu kirchlichen Handlungen -/

/-- Ergebnis zu Satz 3. -/
inductive Satz3 where
  /-- Der Zwang zur kirchlichen Handlung ist unzulässig. -/
  | unzulaessig
  /-- Die Ausnahme greift: Der Betroffene untersteht der berechtigten Gewalt eines Anderen. Das heißt nicht, dass der Zwang damit
      zulässig ist (andere Schranken bleiben). -/
  | ausnahmeGreift
  /-- Satz 3 erfasst den Fall nicht (kein Zwang, oder keine kirchliche Handlung). Das heißt nicht „erlaubt“. -/
  | nichtErfasst
  /-- Nicht entschieden: Eine Wertung (kirchliche Handlung, Gewalt eines Anderen) ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Art 14 StGG Satz 3: Niemand kann zu einer kirchlichen Handlung oder zur Teilnahme an einer kirchlichen Feierlichkeit gezwungen
    werden, soweit er nicht der nach dem Gesetz hiezu berechtigten Gewalt eines Anderen untersteht. `zwang`: Es wird Zwang ausgeübt
    (Tatsache); `kirchlicheHandlung`: Es geht um eine kirchliche Handlung oder Feierlichkeit (Wertung); `gewaltEinesAnderen`: Der
    Betroffene untersteht der nach dem Gesetz berechtigten Gewalt eines Anderen (Wertung, Voreinstellung `offen`). -/
def satz3 (zwang : Bool) (kirchlicheHandlung : Wertung) (gewaltEinesAnderen : Wertung := .offen) : Satz3 :=
  match Wertung.und (Wertung.ofBool zwang) kirchlicheHandlung with
  | .nein => .nichtErfasst
  | .offen => .offen
  | .ja =>
    match gewaltEinesAnderen with
    | .nein => .unzulaessig
    | .ja => .ausnahmeGreift
    | .offen => .offen

/-- Alle vier Ausgänge am Beispiel (Nicht-Leerheit). -/
theorem satz3_ausgaenge :
    satz3 true .ja .nein = .unzulaessig ∧ satz3 true .ja .ja = .ausnahmeGreift ∧
    satz3 false .ja .nein = .nichtErfasst ∧ satz3 true .ja .offen = .offen := by
  decide

/-- Unzulässig genau dann, wenn Zwang vorliegt, eine kirchliche Handlung betroffen ist und die Gewalt eines Anderen `nein` ist. -/
theorem satz3_unzulaessig_iff (z : Bool) (k g : Wertung) :
    satz3 z k g = .unzulaessig ↔ z = true ∧ k = .ja ∧ g = .nein := by
  cases z <;> cases k <;> cases g <;> simp [satz3, Wertung.und, Wertung.ofBool]

/-- Ohne Zwang ist Satz 3 nicht erfasst, gleich wie die Wertungen stehen (nie „unzulässig“, nie „erlaubt“). -/
theorem satz3_ohne_zwang (k g : Wertung) : satz3 false k g = .nichtErfasst := by
  cases k <;> cases g <;> rfl

/-- `nichtErfasst` und `ausnahmeGreift` sind keine Aussage „zulässig“: Die Ausgänge sind getrennt von `unzulaessig`, und das Modell hat
    keinen Ausgang „erlaubt“. Ausgewiesen als Aufzählung der Ausgänge. -/
theorem satz3_nicht_erlaubt (z : Bool) (k g : Wertung) :
    satz3 z k g = .unzulaessig ∨ satz3 z k g = .ausnahmeGreift ∨ satz3 z k g = .nichtErfasst ∨ satz3 z k g = .offen := by
  cases z <;> cases k <;> cases g <;> simp [satz3, Wertung.und, Wertung.ofBool]

/-- Eine feststehende Antwort bleibt bei Verfeinerung der offenen Wertungen gleich (Satz 3). -/
theorem satz3_bestimmt_bleibt (z : Bool) {k k' g g' : Wertung} (hk : Wertung.Verfeinert k k') (hg : Wertung.Verfeinert g g')
    (h : satz3 z k g ≠ .offen) : satz3 z k' g' = satz3 z k g := by
  cases z <;> cases k <;> cases k' <;> cases g <;> cases g' <;>
    simp_all [satz3, Wertung.und, Wertung.ofBool, Wertung.Verfeinert]

/-- **Schluss aus RS0048112:** Ein religionsmündiges Kind (ab 14) hat in der Religionsfrage keine gesetzliche Vertretung mehr; das Modell
    liest das als keine berechtigte Gewalt eines Anderen (`nein`). Davor ist die Wertung `offen`. Für Erwachsene (`alter` ≥ 18) ist das
    `nein` keine Aussage von RS0048112, sondern die Annahme, dass keine andere berechtigte Gewalt (Anstalts-, Dienst-, Wehrgewalt)
    besteht; sie ist nicht überschreibbar (kein Parameter, ausgewiesen als Einschränkung des Modells). -/
def gewaltInReligionsfrage (alter : Nat) : Wertung :=
  if religionsmuendig alter then .nein else .offen

/-- Satz 3 für ein Kind (oder einen Erwachsenen) gleich welchen Alters: Die Gewalt eines Anderen in der Religionsfrage folgt aus dem
    Alter. -/
def satz3Kind (alter : Nat) (zwang : Bool) (kirchlicheHandlung : Wertung) : Satz3 :=
  satz3 zwang kirchlicheHandlung (gewaltInReligionsfrage alter)

/-- Grenzen beidseitig: Mit 13 offen, mit 14 unzulässig (Zwang zu einer kirchlichen Handlung, religionsmündig); ein Erwachsener (30) wie
    ein 14-Jähriger (für den Erwachsenen unter der Annahme des Modells, dass keine andere berechtigte Gewalt besteht). -/
theorem satz3_kind_grenzen :
    satz3Kind 13 true .ja = .offen ∧ satz3Kind 14 true .ja = .unzulaessig ∧ satz3Kind 30 true .ja = .unzulaessig ∧
    satz3Kind 14 false .ja = .nichtErfasst := by
  decide

end AustrianLawLean.StGG.Glaube
