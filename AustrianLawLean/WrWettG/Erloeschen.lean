import AustrianLawLean.WrWettG.Bewilligung

/-!
# Wiener Wettengesetz: Anzeigen, Erlöschen, Entziehung und Ruhen (§§ 7, 8 und 9)

Fassung: RIS, Wiener Landesrecht, geltende Fassung am 25. Dezember 2026 (Gesetzesnummer 20000511): § 7 (`LWI40012700`), § 8
(`LWI40013600`), § 9 (`LWI40011134`).

Zitate (wörtlich, teils mit […] gekürzt):
* **§ 7 Abs 2 Satz 1:** „Die Behörde hat Anzeigen binnen zwei Monaten nach Erstattung der Anzeige mit Bescheid zur Kenntnis zu
  nehmen, wenn die geforderten Voraussetzungen gegeben sind.“
* **§ 7 Abs 3:** „Sind die gesetzlichen Voraussetzungen im Falle einer Anzeige nach Abs. 1 lit. a oder b nicht erfüllt, hat die
  Behörde dies innerhalb von zwei Monaten nach Erstattung der Anzeige mit Bescheid festzustellen und die Bestellung der Person zu
  untersagen.“
* **§ 8 Abs 1:** „Die Bewilligung erlischt a) durch Fristablauf; b) durch Zurücklegung der Bewilligung durch die Wettunternehmerin
  oder den Wettunternehmer; c) durch Untergang der juristischen Person oder der Personengesellschaft sowie durch Ableben der
  natürlichen Person; d) bei Zeitablauf des befristeten Bonitätsnachweises, sofern nicht rechtzeitig vor Fristablauf neuerlich ein
  Bonitätsnachweis gemäß § 12 Abs. 1 vorgelegt wurde; e) durch rechtskräftige Entziehung der Bewilligung.“
* **§ 8 Abs 2 lit b, c und f:** „sich nachträglich herausstellt, dass die Bewilligungsvoraussetzungen schon zum Zeitpunkt der
  Erteilung der Bewilligung nicht gegeben waren“, „festgestellt wird, dass in einer Betriebsstätte illegales Glücksspiel betrieben
  wird“ und „es sich bei Übertretungen nach § 24 Abs. 1 Z 14 um schwerwiegende, wiederholte oder systematische Übertretungen oder
  eine Kombination davon handelt.“
* **§ 9 Abs 2:** „Vor Wiederaufnahme der bewilligten Tätigkeit muss die Bewilligungsinhaberin oder der Bewilligungsinhaber dies der
  Behörde und der Wirtschaftskammer Wien schriftlich unter Bekanntgabe des Wiederaufnahmezeitpunktes zur Kenntnis bringen. Erst
  danach darf die Tätigkeit als Wettunternehmerin oder Wettunternehmer wieder ausgeübt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 8 Abs 1 gilt in dieser Fassung seit dem 7. Juli 2018 (LGBl. Nr. 40/2018, § 30 Abs 6; RIS `LWI40012675`); die Stammfassung kannte
Erlöschen auch bei zwei Bestrafungen und bei versäumter Anzeige (dort § 8 Abs 1 lit f und g). § 8 Abs 2 lit a bis c galten in der
Sache seit dem 14. Mai 2016 (mit anderen Verweisen). Lit f kam mit dem 7. August 2019 dazu. § 7 gilt seit dem 7. Jänner 2019
(§ 30 Abs 4), § 9 seit dem 14. Mai 2016. Vor diesen Tagen geben die Funktionen `none`.

## Rechtsprechung

Abgefragt (VwGH): `ris.py judikatur "WettenG Wr §7"`, `"… §8"`, `"… §9"`: je 0 Treffer. Keine Rechtsprechung zu diesem Modul.

## Befunde

* **Ein abgelaufener Bonitätsnachweis beendet die Bewilligung, auch ohne Bescheid (`bonitaet_ohne_erneuerung`):** Nur wer vor
  Fristablauf neu nachweist, bleibt bewilligt.
* **Die Behörde darf die Anzeige nur bei lit a und b untersagen (`untersagung_nur_bei_personen`):** Für die Auflassung einer
  Betriebsstätte oder das Zurücklegen (lit c) nennt § 7 Abs 3 keine Untersagung.

## Nicht modelliert

* „unverzüglich“ in § 7 Abs 1 (Wertung ohne Tageszahl) und die Folgen, wenn die Behörde die zwei Monate versäumt (nicht geregelt).
* Ob die zwei Monate des § 7 Abs 2 und 3 auf einen Werktag rücken (§ 33 Abs 2 AVG), ist offen: Die Funktion nennt nur den rechnerischen Tag, an
  dem keine Handlung der Partei hängt. Ebenso die Sonderregeln der COVID-19-Zeit 2020 (nicht geprüft).
* § 9 Abs 1 (Ruhen ist der Behörde und der Fachorganisation der Wirtschaftskammer bekannt zu geben): ohne Frist und Rechtsfolge.
* § 8 Abs 2 lit a bis c: Ob eine Voraussetzung weggefallen ist, ist Eingabe (§§ 4, 5 und 11: `Voraussetzungen`, `Bewilligung`).
  Lit d und e: `Bewilligung.entziehungLesartSumme`, `Bewilligung.entziehungWegenFehlenderAnzeige`.
* Das Verfahren der Entziehung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7, 8, 9 Wiener Wettengesetz | `bonitaet_ohne_erneuerung`, `untersagung_nur_bei_personen`, `zuruecklegung_bleibt_erloschen`, `wiederaufnahme_braucht_beide`

namespace AustrianLawLean.WrWettG.Erloeschen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- § 7 Abs 1 lit a bis c: die anzeigepflichtigen Umstände. -/
inductive Anzeigegrund where
  | geschaeftsfuehrung
  | verantwortlichePerson
  | auflassungOderZuruecklegen
  deriving DecidableEq, Repr

/-- § 7 Abs 1 lit a und b: die anzuschließenden Nachweise, als (§ 4 Abs 1 lit a bis c, § 10 Abs 1 Z 3 und 4). -/
def nachweise : Anzeigegrund → Bool × Bool
  | .geschaeftsfuehrung => (true, false)
  | .verantwortlichePerson => (true, true)
  | .auflassungOderZuruecklegen => (false, false)

/-- Der Spruch der Behörde nach § 7 Abs 2 und 3. -/
inductive Spruch where
  | kenntnisnahme
  | untersagung
  deriving DecidableEq, Repr

def anzeigeGeltungAb : Datum := ⟨2019, 1, 7⟩

/-- § 7 Abs 2 und 3: Welcher Bescheid ergeht? `none`: vor dem 7. Jänner 2019, offene Voraussetzungen, oder der Text nennt keinen
    (Voraussetzungen fehlen bei lit c). -/
def spruch (erstattet : Datum) (g : Anzeigegrund) (voraussetzungen : Wertung) : Option Spruch :=
  if Datum.lt erstattet anzeigeGeltungAb then none
  else match voraussetzungen with
    | .ja => some .kenntnisnahme
    | .nein => if g = .auflassungOderZuruecklegen then none else some .untersagung
    | .offen => none

/-- § 7 Abs 2 und 3: der rechnerisch letzte Tag, an dem die Behörde binnen zwei Monaten entscheiden soll. -/
def entscheidungBis (erstattet : Datum) : Option Datum :=
  if Datum.lt erstattet anzeigeGeltungAb then none else some (Datum.plusMonate erstattet 2)

/-- § 8 Abs 1: die Tatsachen, die das Erlöschen auslösen. -/
structure Bewilligungsstand where
  /-- lit a: letzter Tag der Befristung. -/
  befristetBis : Datum
  /-- lit b: Tag der Zurücklegung. -/
  zurueckgelegtAm : Option Datum
  /-- lit c: Tag des Untergangs oder Ablebens. -/
  untergangAm : Option Datum
  /-- lit d: letzter Tag des befristeten Bonitätsnachweises; `none`: unbefristet. -/
  bonitaetBis : Option Datum
  /-- lit d: Tag, an dem ein neuer Nachweis nach § 12 Abs 1 vorgelegt wurde. -/
  neuerNachweisAm : Option Datum
  /-- lit d: letzter Tag dieses neuen Nachweises; `none`: unbefristet. -/
  neuerNachweisBis : Option Datum
  /-- lit e: Tag der Rechtskraft der Entziehung. -/
  entzogenAm : Option Datum
  /-- Tag, an dem die Bewilligung nach der Stammfassung erloschen ist (dort § 8 Abs 1 lit f und g: zwei Bestrafungen,
  versäumte Anzeige; 14. Mai 2016 bis 6. Juli 2018). Eine so erloschene Bewilligung bleibt erloschen. Tage außerhalb dieses
  Zeitraums sind unmöglich (`erloschen` gibt dann `none`). -/
  frueherErloschenAm : Option Datum

/-- § 8 Abs 1 in der geltenden Fassung (LGBl. Nr. 40/2018, § 30 Abs 6). -/
def erloeschenGeltungAb : Datum := ⟨2018, 7, 7⟩

private def eingetreten (ereignis : Option Datum) (stichtag : Datum) : Bool :=
  ereignis.any (fun e => Datum.le e stichtag)

/-- § 8 Abs 1 lit d: Der befristete Nachweis ist abgelaufen und kein neuer wurde „rechtzeitig vor Fristablauf“ vorgelegt.
    Läuft auch der neue Nachweis ab, erlischt die Bewilligung ebenso; bei mehreren Erneuerungen gibt der Aufrufer die letzte als
    `bonitaetBis` und ihre Nachfolgerin an. **Lesart:** rechtzeitig ist die Vorlage bis einschließlich des letzten Tages. -/
def bonitaetAbgelaufen (b : Bewilligungsstand) (stichtag : Datum) : Bool :=
  b.bonitaetBis.any (fun ende => Datum.lt ende stichtag &&
    (!(b.neuerNachweisAm.any (fun n => Datum.le n ende)) || b.neuerNachweisBis.any (fun neu => Datum.lt neu stichtag)))

/-- Liegt ein angegebener Tag des früheren Erlöschens außerhalb der Stammfassung (14. Mai 2016 bis 6. Juli 2018)? -/
def frueherUnmoeglich (b : Bewilligungsstand) : Bool :=
  b.frueherErloschenAm.any (fun e => Datum.lt e ⟨2016, 5, 14⟩ || !Datum.lt e erloeschenGeltungAb)

/-- § 8 Abs 1: Ist die Bewilligung am Stichtag erloschen? `none` vor dem 7. Juli 2018 und bei unmöglichem `frueherErloschenAm`. Am letzten Tag der Befristung besteht sie noch;
    Zurücklegung, Untergang und Entziehung wirken **in diesem Modell** ab dem Ereignistag (Lesart, der Text nennt keine Uhrzeit). -/
def erloschen (b : Bewilligungsstand) (stichtag : Datum) : Option Bool :=
  if Datum.lt stichtag erloeschenGeltungAb || frueherUnmoeglich b then none
  else some (Datum.lt b.befristetBis stichtag || eingetreten b.zurueckgelegtAm stichtag || eingetreten b.untergangAm stichtag
    || bonitaetAbgelaufen b stichtag || eingetreten b.entzogenAm stichtag
    || b.frueherErloschenAm.isSome)

/-- § 8 Abs 2 lit a, b, c und f: die Entziehungsgründe (lit d und e stehen in `Bewilligung`). -/
structure Entziehungslage where
  /-- lit a: Voraussetzungen weggefallen, „insbesondere“ die Zuverlässigkeit. -/
  voraussetzungenWeggefallen : Wertung
  /-- lit b: nachträglich stellt sich heraus, dass sie schon bei Erteilung fehlten. -/
  vonAnfangAnNicht : Wertung
  /-- lit c: illegales Glücksspiel in einer Betriebsstätte festgestellt. -/
  illegalesGluecksspiel : Bool
  /-- lit f: Übertretungen nach § 24 Abs 1 Z 14 sind schwerwiegend, wiederholt oder systematisch. -/
  qualifizierteZ14 : Wertung

def litFGeltungAb : Datum := ⟨2019, 8, 7⟩

/-- § 8 Abs 2: Muss die Behörde nach lit a, b, c oder f entziehen? Lit a bis c standen in der Sache schon in der Stammfassung
    (dort „zurückzunehmen“), daher `none` erst vor dem 14. Mai 2016. Lit f zählt erst ab dem 7. August
    2019. `nein` heißt nur: keiner dieser vier Gründe. -/
def entziehungAbcf (l : Entziehungslage) (stichtag : Datum) : Option Wertung :=
  if Datum.lt stichtag ⟨2016, 5, 14⟩ then none
  else some (Wertung.oder l.voraussetzungenWeggefallen (Wertung.oder l.vonAnfangAnNicht
    (Wertung.oder (Wertung.ofBool l.illegalesGluecksspiel)
      (if Datum.lt stichtag litFGeltungAb then .nein else l.qualifizierteZ14))))

/-- § 9 Abs 2: Darf die Tätigkeit nach dem Ruhen am Tag `taetig` wieder ausgeübt werden? Verlangt sind die schriftliche Mitteilung an
    **beide** (Behörde und Wirtschaftskammer Wien) mit dem Wiederaufnahmezeitpunkt. Am Tag der letzten Mitteilung bleibt es `offen`
    (Reihenfolge am selben Tag); vor dem angekündigten Zeitpunkt ebenfalls `offen`, weil der Text nur „danach“ die Mitteilung nennt.
    `none` vor dem 14. Mai 2016. -/
def wiederaufnahme (behoerde kammer : Option Datum) (angekuendigt taetig : Datum) : Option Wertung :=
  if Datum.lt taetig ⟨2016, 5, 14⟩ then none
  else match behoerde, kammer with
    | some b, some k =>
      if Datum.lt taetig b || Datum.lt taetig k then some .nein
      else if Datum.le taetig b || Datum.le taetig k || Datum.lt taetig angekuendigt then some .offen
      else some .ja
    | _, _ => some .nein

/-! ## Sätze -/

/-- Untersagt wird nur eine Bestellung (lit a oder b), nie die Auflassung oder das Zurücklegen. -/
theorem untersagung_nur_bei_personen (d : Datum) (g : Anzeigegrund) (w : Wertung)
    (h : spruch d g w = some .untersagung) : g ≠ .auflassungOderZuruecklegen := by
  unfold spruch at h
  split at h
  · cases h
  · cases w with
    | ja => cases h
    | offen => cases h
    | nein =>
      dsimp only at h
      split at h
      · cases h
      · assumption

/-- Ist der befristete Nachweis abgelaufen und keiner nachgereicht, so ist die Bewilligung erloschen. -/
theorem bonitaet_ohne_erneuerung (b : Bewilligungsstand) (s ende : Datum) (hs : Datum.lt s erloeschenGeltungAb = false)
    (hf : frueherUnmoeglich b = false) (h : b.bonitaetBis = some ende) (hn : b.neuerNachweisAm = none) (ha : Datum.lt ende s = true) :
    erloschen b s = some true := by
  unfold erloschen bonitaetAbgelaufen
  simp [hs, hf, h, hn, ha]

/-- Eine zurückgelegte Bewilligung ist ab dem Tag der Zurücklegung erloschen, gleich wie die übrigen Tatsachen liegen. -/
theorem zuruecklegung_bleibt_erloschen (b : Bewilligungsstand) (z s : Datum) (hs : Datum.lt s erloeschenGeltungAb = false)
    (hf : frueherUnmoeglich b = false) (h : b.zurueckgelegtAm = some z) (hz : Datum.le z s = true) : erloschen b s = some true := by
  unfold erloschen eingetreten
  simp [hs, hf, h, hz]

/-- Fehlt eine der beiden Mitteilungen, darf nicht wieder begonnen werden. -/
theorem wiederaufnahme_braucht_beide (k : Option Datum) (a t : Datum) :
    wiederaufnahme none k a t ≠ some .ja ∧ wiederaufnahme k none a t ≠ some .ja := by
  unfold wiederaufnahme
  constructor <;> split <;> cases k <;> simp

/-- § 8 Abs 2 lit a mit § 11: Steht die Unzuverlässigkeit fest, ist zu entziehen (Anwendung: die Zuverlässigkeit ist eine
    Voraussetzung). -/
theorem unzuverlaessig_entzieht (l : Entziehungslage) (s : Datum) (hs : Datum.lt s ⟨2016, 5, 14⟩ = false)
    (lage : Bewilligung.Lage) (h : lage.versagungsgrundFeststehend = true)
    (hl : l.voraussetzungenWeggefallen = Wertung.nicht (Bewilligung.zuverlaessig lage)) :
    entziehungAbcf l s = some .ja := by
  unfold entziehungAbcf
  rw [hs, hl, Bewilligung.feststehend_schlaegt_offen lage h]
  cases l.vonAnfangAnNicht <;> cases l.illegalesGluecksspiel <;> cases l.qualifizierteZ14 <;>
    cases Datum.lt s litFGeltungAb <;> rfl

/-! ## Beispiele -/

example : spruch ⟨2026, 3, 2⟩ .verantwortlichePerson .ja = some .kenntnisnahme ∧
    spruch ⟨2026, 3, 2⟩ .geschaeftsfuehrung .nein = some .untersagung ∧
    spruch ⟨2026, 3, 2⟩ .auflassungOderZuruecklegen .nein = none ∧
    spruch ⟨2026, 3, 2⟩ .geschaeftsfuehrung .offen = none ∧
    spruch ⟨2019, 1, 6⟩ .geschaeftsfuehrung .ja = none := by decide

example : entscheidungBis ⟨2026, 3, 2⟩ = some ⟨2026, 5, 2⟩ ∧ entscheidungBis ⟨2025, 12, 31⟩ = some ⟨2026, 2, 28⟩ := by decide

example : nachweise .verantwortlichePerson = (true, true) ∧ nachweise .geschaeftsfuehrung = (true, false) := by decide

/-- Bewilligt bis 30. 6. 2027, Bonitätsnachweis bis 30. 6. 2026. -/
def musterStand : Bewilligungsstand := ⟨⟨2027, 6, 30⟩, none, none, some ⟨2026, 6, 30⟩, none, none, none, none⟩

/-- Am letzten Tag des Nachweises besteht die Bewilligung, am Tag danach nicht; ein Nachweis am letzten Tag erhält sie, einer am
    nächsten Tag nicht. -/
example : erloschen musterStand ⟨2026, 6, 30⟩ = some false ∧ erloschen musterStand ⟨2026, 7, 1⟩ = some true ∧
    erloschen { musterStand with neuerNachweisAm := some ⟨2026, 6, 30⟩ } ⟨2026, 7, 1⟩ = some false ∧
    erloschen { musterStand with neuerNachweisAm := some ⟨2026, 7, 1⟩ } ⟨2026, 7, 1⟩ = some true ∧
    erloschen { musterStand with bonitaetBis := none } ⟨2027, 6, 30⟩ = some false ∧
    erloschen { musterStand with bonitaetBis := none } ⟨2027, 7, 1⟩ = some true ∧
    erloschen { musterStand with untergangAm := some ⟨2026, 5, 1⟩ } ⟨2026, 4, 30⟩ = some false ∧
    erloschen { musterStand with untergangAm := some ⟨2026, 5, 1⟩ } ⟨2026, 5, 1⟩ = some true ∧
    erloschen { musterStand with entzogenAm := some ⟨2026, 5, 1⟩ } ⟨2026, 5, 2⟩ = some true ∧
    erloschen musterStand ⟨2018, 7, 6⟩ = none ∧ erloschen musterStand ⟨2018, 7, 7⟩ = some false := by decide

/-- Nach der Stammfassung erloschen bleibt erloschen; ein Tag vor dem Gesetz oder ab der neuen Fassung ist unmöglich. -/
example : erloschen { musterStand with frueherErloschenAm := some ⟨2017, 3, 1⟩ } ⟨2026, 1, 1⟩ = some true ∧
    erloschen { musterStand with frueherErloschenAm := some ⟨2016, 5, 14⟩ } ⟨2026, 1, 1⟩ = some true ∧
    erloschen { musterStand with frueherErloschenAm := some ⟨2016, 5, 13⟩ } ⟨2026, 1, 1⟩ = none ∧
    erloschen { musterStand with frueherErloschenAm := some ⟨2018, 7, 6⟩ } ⟨2026, 1, 1⟩ = some true ∧
    erloschen { musterStand with frueherErloschenAm := some ⟨2018, 7, 7⟩ } ⟨2026, 1, 1⟩ = none := by decide

/-- Auch der neue Nachweis läuft ab: bis 31. Dezember 2026 bewilligt, am 1. Jänner 2027 erloschen. -/
example : erloschen { musterStand with neuerNachweisAm := some ⟨2026, 6, 1⟩, neuerNachweisBis := some ⟨2026, 12, 31⟩ }
      ⟨2026, 12, 31⟩ = some false ∧
    erloschen { musterStand with neuerNachweisAm := some ⟨2026, 6, 1⟩, neuerNachweisBis := some ⟨2026, 12, 31⟩ }
      ⟨2027, 1, 1⟩ = some true := by decide

/-- Nur lit f: Vor dem 7. August 2019 kein Grund, ab dann einer. -/
example : entziehungAbcf ⟨.nein, .nein, false, .ja⟩ ⟨2019, 8, 6⟩ = some .nein ∧
    entziehungAbcf ⟨.nein, .nein, false, .ja⟩ ⟨2019, 8, 7⟩ = some .ja ∧
    entziehungAbcf ⟨.nein, .nein, true, .nein⟩ ⟨2026, 1, 1⟩ = some .ja ∧
    entziehungAbcf ⟨.offen, .nein, false, .nein⟩ ⟨2026, 1, 1⟩ = some .offen ∧
    entziehungAbcf ⟨.ja, .nein, false, .nein⟩ ⟨2016, 5, 13⟩ = none ∧
    entziehungAbcf ⟨.ja, .nein, false, .nein⟩ ⟨2016, 5, 14⟩ = some .ja := by decide

example : wiederaufnahme (some ⟨2026, 3, 1⟩) (some ⟨2026, 3, 3⟩) ⟨2026, 3, 10⟩ ⟨2026, 3, 2⟩ = some .nein ∧
    wiederaufnahme (some ⟨2026, 3, 1⟩) (some ⟨2026, 3, 3⟩) ⟨2026, 3, 10⟩ ⟨2026, 3, 3⟩ = some .offen ∧
    wiederaufnahme (some ⟨2026, 3, 1⟩) (some ⟨2026, 3, 3⟩) ⟨2026, 3, 10⟩ ⟨2026, 3, 9⟩ = some .offen ∧
    wiederaufnahme (some ⟨2026, 3, 1⟩) (some ⟨2026, 3, 3⟩) ⟨2026, 3, 10⟩ ⟨2026, 3, 10⟩ = some .ja ∧
    wiederaufnahme (some ⟨2026, 3, 1⟩) none ⟨2026, 3, 10⟩ ⟨2026, 3, 10⟩ = some .nein := by decide

end AustrianLawLean.WrWettG.Erloeschen
