import AustrianLawLean.IO.WirkungEroeffnung

/-!
# Unfällige und bedingte Forderungen, Bürgen und Mitschuldner im Insolvenzverfahren (§§ 14 bis 18a IO)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 14 (`NOR40236885`), § 15 (`NOR40236886`), § 16 (`NOR40236887`), § 17 (`NOR40236888`), § 18 (`NOR40236889`), § 18a (`NOR40118396`).

* **§ 14 Abs 1:** Forderungen, „die nicht auf eine Geldleistung gerichtet sind oder deren Geldbetrag unbestimmt oder nicht in inländischer Währung festgesetzt ist“, zählen mit ihrem Schätzwert bei der Eröffnung.
* **§ 14 Abs 2 und 3:** Noch nicht fällige Forderungen „gelten im Insolvenzverfahren als fällig“. Unverzinsliche werden auf den Betrag gekürzt, der „mit Hinzurechnung der gesetzlichen Zinsen“ bis zur Fälligkeit den vollen Betrag ergibt.
* **§ 15:** Wiederkehrende Leistungen „von bestimmter Dauer“ werden abgezinst zusammengerechnet, solche „von unbestimmter Dauer“ geschätzt.
* **§ 16:** Bei einer bedingten Forderung kann der Gläubiger Sicherstellung begehren, bei einer auflösenden Bedingung auch Zahlung, „wenn er für den Fall, daß die Bedingung eintritt, Sicherheit leistet“.
* **§ 17:** Bürgen und Mitschuldner bekommen Ersatz für Zahlungen „vor oder nach der Eröffnung“, „soweit ihnen ein Rückgriff gegen den Schuldner zusteht“. Künftige Zahlungen können sie nur für den Fall anmelden, dass der Gläubiger die Forderung „nicht geltend“ macht.
* **§ 18:** Der Gläubiger kann „bis zu seiner vollen Befriedigung“ gegen jeden insolventen Mitschuldner „den ganzen Betrag der zur Zeit der Eröffnung des Insolvenzverfahrens noch ausständigen Forderung“ geltend machen. Um einen Überschuss findet der Rückgriff statt.
* **§ 18a:** Unter den Voraussetzungen des § 16 EKEG nur „den Ausfall oder, solange dieser nicht endgültig feststeht, den mutmaßlichen Ausfall“.

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm (Justiz), IO/KO: § 14 4/44, § 15 1/10, § 16 3/16, § 17 0/12, § 18 1/6, § 18a 0/0; je Norm sind höchstens die 20 bis 25 jüngsten Rechtssätze gelesen. Bis 30. Juni 2010 hieß das Gesetz Konkursordnung (KO).

* **OGH RS0117623** (zur KO, zuletzt 2026): Das Begehren, einen Vertrag aufzuheben, wird zum Geldanspruch, »der gemäß §14 KO mit dem Schätzwert anzumelden ist«. **RS0132004** (zur IO): Auch eine Pflicht »Zug-um-Zug« macht die Forderung unbestimmt. **RS0064079** (zur KO): Nicht anzumelden sind Ansprüche, die nicht in das Vermögen zu vollstrecken sind, »wie etwa Unterlassungsansprüche«.
* **OGH RS0117555** (zur KO): Materiell »ändert sich jedoch die Fälligkeit nicht«. **RS0064139** (zur KO): § 14 Abs 2 »bezieht sich nicht auf das Rechtsverhältnis des Bürgen«. **RS0064135** (zur KO): Forderungen der Masse werden nicht vorzeitig fällig.
* **OGH RS0051527** (zur KO, zuletzt 2026): Bedingt nach § 16 sind auch »gesetzlich bedingte Ansprüche«. **RS0124734** (zur KO): Künftige Schäden sind »als bedingte Konkursforderungen« mit dem Schätzwert anzumelden.
* **OGH RS0143818** (17 Ob 2/26g, zur IO): Der Gläubiger darf »im Ergebnis nicht mehr als 100 % seiner Forderung erhalten«; Teilzahlungen nach der Feststellung der Forderung sind bei der Schlussverteilung zu berücksichtigen.

* **OGH RS0051502** (zur KO und AO, zuletzt 2019): Wiederkehrende Leistungen sind »zwingend« zusammenzurechnen, auch »vertragliche Unterhaltsansprüche«. **RS0012672** (zur KO): Bei aufschiebender Bedingung geht der Anspruch »nur auf Sicherstellung mittels gerichtlichen Erlages«.
* **OGH RS0118698** (zur KO): Bei Teilzahlung vor der Eröffnung kann sich der Bürge »neben dem Gläubiger am Verfahren beteiligen«; bei Teilzahlung danach »bleibt hingegen der Hauptgläubiger mit seiner ganzen Forderung am Verfahren beteiligt«. **RS0118699** (zur KO): Löst ein Mitverpflichteter sie ein, »tritt der Einlösende in die Teilnahmerechte des Hauptgläubigers ein«. **RS0119680** (zur KO): Für § 17 Abs 2 zählen auch Dritte, die ein Pfand bestellt haben.
* **OGH RS0064200** (zur KO, zuletzt 2026): Der Gläubiger nimmt mit der vollen Forderung »bis zu ihrer vollen Tilgung« teil.

## Befunde

* **Der Zeitpunkt der Teilzahlung zählt** (`io_solidarschuld_beispiele`): Zahlt der Bürge 6000 von 10 000 Euro nach der Eröffnung, bekommt der Gläubiger bei 20 Prozent Quote 2000 Euro; zahlt er davor, nur 800.
* **Nie mehr als die Forderung** (`nie_mehr_als_die_forderung`): Quote und Teilzahlungen zusammen übersteigen sie nie.
* **Abzinsen kostet wenig** (`io_abzinsung_beispiele`): Wer ein Jahr nach der Eröffnung 1040 Euro bekäme, kann 1000 anmelden.

## Auslegung

* **Einfache Zinsen, Jahr zu 365 Tagen** (§ 14 Abs 3): Das Gesetz nennt nur die „gesetzlichen Zinsen“. Den Satz gibt der Aufrufer an; vier Prozent nach § 1000 Abs 1 ABGB sind der Regelfall. Dieselbe Formel (36 500 mal Forderung, geteilt durch 36 500 plus Zinsfuß mal Tage) verwendete das Berufungsgericht in 5 Ob 311/81 (zur KO).
* **„von der Eröffnung“ an** (§ 14 Abs 3): gerechnet ab dem Beginn der Wirkung nach § 2 Abs 1. Vom Tag der Bekanntmachung an wäre es ein Tag mehr.
* **Zahlung des Bürgen nach der Eröffnung** (§ 17 Abs 1): Der Wortlaut gibt ihm Ersatz auch dafür. Neben dem Gläubiger, der noch mit der ganzen Forderung teilnimmt, gilt das nach RS0118698 nicht (`ersatzCent`).
* **Volle Befriedigung durch einen Dritten nach der Eröffnung** (§ 18 Abs 1): Mit ihr endet das Recht des Gläubigers („bis zu seiner vollen Befriedigung“). Eine Teilzahlung ändert den Betrag nicht, mit dem er teilnimmt.

## Zeitlicher Bereich

* §§ 14 bis 18 idF BGBl. I Nr. 147/2021 ab 27. Juli 2021, § 18a idF BGBl. I Nr. 29/2010 ab 1. Juli 2010 (§ 273). Ältere Fassungen sind nicht verglichen; die Module prüfen keinen Stichtag.

## Nicht modelliert

* Wie geschätzt wird (§ 14 Abs 1, § 15 Abs 2) und welcher Wechselkurs gilt. Ob ein Anspruch überhaupt anzumelden ist (RS0064079).
* Einlösung der Forderung durch Mitverpflichtete (§ 17 Abs 3, § 1422 ABGB). Der Umfang des Rückgriffs: `ABGB.Solidarschuld`.
* Zahlungen des Schuldners selbst nach der Eröffnung und Zinsen ab der Eröffnung (§ 58).
* Die Voraussetzungen des § 16 EKEG rechnet `EKEG.Sicherheiten`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 14, 15, 16, 17, 18, 18a IO (Schätzwert, Abzinsung, bedingte Forderungen, Bürgen und Mitschuldner) | `io_schaetzwert_faelle`, `abgezinst_genau`, `io_abzinsung_beispiele`, `anmeldbar_hoechstens_betrag`, `io_bedingte_forderung`, `io_buerge_beispiele`, `io_solidarschuld_beispiele`, `nie_mehr_als_die_forderung`, `io_ausfall_beispiele`

namespace AustrianLawLean.IO.ForderungenMitverpflichtete

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.IO.WirkungEroeffnung (wirkungsbeginn)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Schätzwert, Fälligkeit und Abzinsung (§§ 14 und 15) -/

/-- Worauf die Forderung gerichtet ist. -/
inductive Inhalt where
  /-- Auf einen bestimmten Betrag in Euro. -/
  | bestimmtInEuro
  /-- Auf einen bestimmten Betrag in fremder Währung. -/
  | fremdeWaehrung
  /-- Auf Geld, aber der Betrag ist unbestimmt. -/
  | unbestimmterBetrag
  /-- Nicht auf Geld, etwa auf Lieferung oder Vertragsaufhebung (RS0117623). -/
  | andereLeistung
  deriving DecidableEq, Repr

/-- § 14 Abs 1: Ist die Forderung mit ihrem Schätzwert in inländischer Währung zur Zeit der Eröffnung geltend zu machen? Sonst mit dem Betrag, auf den sie lautet.
    * @key p14/abs1 -/
def mitSchaetzwert (i : Inhalt) : Bool := i ≠ .bestimmtInEuro

/-- Nur eine Forderung auf einen bestimmten Eurobetrag braucht keinen Schätzwert. -/
theorem io_schaetzwert_faelle : mitSchaetzwert .bestimmtInEuro = false ∧ mitSchaetzwert .fremdeWaehrung = true ∧ mitSchaetzwert .unbestimmterBetrag = true ∧ mitSchaetzwert .andereLeistung = true := by decide

/-- § 14 Abs 3: Der Betrag, der mit den gesetzlichen Zinsen bis zur Fälligkeit die volle Forderung ergibt, auf ganze Cent abgerundet. Einfache Zinsen, das Jahr zu 365 Tagen; `satz` in Basispunkten, nach § 1000 Abs 1 ABGB 400.
    * @key p14/abs3 -/
def abgezinstCent (betrag satz tage : Nat) : Nat := betrag * 3650000 / (3650000 + satz * tage)

/-- Das Ergebnis trifft den Betrag auf den Cent: Mit Zinsen übersteigt es die volle Forderung nicht, ein Cent mehr würde es. -/
theorem abgezinst_genau (betrag satz tage : Nat) :
    abgezinstCent betrag satz tage * (3650000 + satz * tage) ≤ betrag * 3650000 ∧ betrag * 3650000 < (abgezinstCent betrag satz tage + 1) * (3650000 + satz * tage) := by
  unfold abgezinstCent
  refine ⟨Nat.div_mul_le_self _ _, ?_⟩
  have h : 0 < 3650000 + satz * tage := by omega
  rw [Nat.mul_comm (_ + 1)]
  exact Nat.lt_mul_div_succ (betrag * 3650000) h

/-- Eine Geldforderung mit Fälligkeit. -/
structure Forderung where
  /-- Betrag in Cent. -/
  betrag : Nat
  /-- Tag der Fälligkeit. -/
  faellig : Datum
  /-- Bis zur Fälligkeit sind Zinsen zu zahlen. -/
  verzinslich : Bool
  deriving DecidableEq, Repr

/-- § 14 Abs 2 und 3: Betrag, der im Insolvenzverfahren geltend gemacht werden kann, in Cent. Noch nicht fällige Forderungen „gelten … als fällig“; unverzinsliche werden für die Zeit ab der Eröffnung (Beginn der Wirkung) abgezinst. Zinsen sind im Betrag nicht enthalten.
    * @key p14/abs2
    * @key p14/abs3 -/
def anmeldbarCent (bekanntmachung : Datum) (satz : Nat) (f : Forderung) : Nat :=
  if f.verzinslich then f.betrag else abgezinstCent f.betrag satz (f.faellig.toTag - (wirkungsbeginn bekanntmachung).toTag)

/-- § 15 Abs 1: Wiederkehrende Leistungen von bestimmter Dauer: jede Rate abzinsen und zusammenrechnen. Bei unbestimmter Dauer (Abs 2) zählt der Schätzwert; ihn rechnet das Modell nicht.
    * @key p15/abs1
    * @nicht-modelliert p15/abs2: Schätzung einer Forderung von unbestimmter Dauer; Wertung ohne Rechenregel. -/
def ratenCent (bekanntmachung : Datum) (satz : Nat) (raten : List (Nat × Datum)) : Nat := (raten.map fun r => anmeldbarCent bekanntmachung satz ⟨r.1, r.2, false⟩).sum

/-- 1040 Euro, unverzinslich, fällig genau ein Jahr nach der Eröffnung: anmeldbar sind 1000 Euro. War sie schon fällig oder ist sie verzinslich, bleibt es beim vollen Betrag. -/
theorem io_abzinsung_beispiele :
    let a := anmeldbarCent ⟨2026, 11, 12⟩ 400
    a ⟨104000, ⟨2027, 11, 13⟩, false⟩ = 100000 ∧ a ⟨104000, ⟨2027, 11, 13⟩, true⟩ = 104000 ∧ a ⟨104000, ⟨2026, 11, 13⟩, false⟩ = 104000 ∧ a ⟨104000, ⟨2026, 1, 15⟩, false⟩ = 104000 ∧ a ⟨104000, ⟨2026, 11, 14⟩, false⟩ = 103988 ∧
    ratenCent ⟨2026, 11, 12⟩ 400 [(104000, ⟨2026, 11, 13⟩), (104000, ⟨2027, 11, 13⟩)] = 204000 ∧ ratenCent ⟨2026, 11, 12⟩ 400 [] = 0 := by
  decide +kernel

/-- Abzinsen erhöht den Betrag nie. -/
theorem anmeldbar_hoechstens_betrag (b : Datum) (satz : Nat) (f : Forderung) : anmeldbarCent b satz f ≤ f.betrag := by
  unfold anmeldbarCent abgezinstCent
  split
  · exact Nat.le_refl _
  · apply Nat.div_le_of_le_mul
    rw [Nat.mul_comm]
    exact Nat.mul_le_mul_right _ (Nat.le_add_right _ _)

/-! ## Bedingte Forderungen (§ 16) -/

/-- Die Bedingung der Forderung. -/
inductive Bedingung where
  /-- Die Forderung entsteht erst mit dem Ereignis. -/
  | aufschiebend
  /-- Die Forderung fällt mit dem Ereignis weg. -/
  | aufloesend
  deriving DecidableEq, Repr

/-- § 16: Was der Gläubiger begehren kann. -/
inductive Begehren where
  /-- Nur Sicherstellung der Zahlung. -/
  | sicherstellung
  /-- Zahlung (wahlweise statt der Sicherstellung). -/
  | zahlung
  deriving DecidableEq, Repr

/-- § 16: Zahlung gibt es vor der Entscheidung über die Bedingung nur bei einer auflösenden, und nur gegen Sicherheit für den Fall, dass sie eintritt.
    * @key p16/abs1 -/
def hoechstesBegehren (b : Bedingung) (leistetSicherheit : Bool) : Begehren := if b = .aufloesend && leistetSicherheit then .zahlung else .sicherstellung

/-- Zahlung vorweg nur bei auflösender Bedingung und gegen Sicherheit. -/
theorem io_bedingte_forderung : hoechstesBegehren .aufschiebend true = .sicherstellung ∧ hoechstesBegehren .aufschiebend false = .sicherstellung ∧ hoechstesBegehren .aufloesend true = .zahlung ∧ hoechstesBegehren .aufloesend false = .sicherstellung := by decide

/-! ## Bürgen und Mitschuldner (§ 17) -/

/-- § 17 Abs 1: Was der Bürge oder Mitschuldner für seine Zahlungen begehren kann, in Cent: das vor oder nach der Eröffnung Geleistete, „soweit ihnen ein Rückgriff gegen den Schuldner zusteht“ (`rueckgriff`, etwa `ABGB.Solidarschuld` und § 1358 ABGB). `glaeubigerNimmtTeil`: Der Gläubiger ist noch nicht voll befriedigt und macht die Forderung selbst geltend. Dann bleibt er mit der ganzen Forderung beteiligt (§ 18 Abs 1), und der Bürge nimmt neben ihm nur mit dem vor der Eröffnung Gezahlten teil (RS0118698).
    * @key p17/abs1 -/
def ersatzCent (gezahltVorher gezahltNachher rueckgriff : Nat) (glaeubigerNimmtTeil : Bool) : Nat :=
  min (if glaeubigerNimmtTeil then gezahltVorher else gezahltVorher + gezahltNachher) rueckgriff

/-- § 17 Abs 2: Kann der Bürge wegen künftiger Zahlungen teilnehmen? Anmelden kann er sie nur für den Fall, dass der Gläubiger die Forderung nicht selbst geltend macht; dieselbe Forderung nimmt nicht zweimal teil.
    * @key p17/abs2
    * @nicht-modelliert p17/abs3: Einlösung der Forderung vom Gläubiger oder einem Nachmann; Übergang der Rechte nach § 1422 ABGB. -/
def kuenftigerRegress (glaeubigerMachtGeltend : Bool) : Ausgang := if glaeubigerMachtGeltend then .ausgeschlossen else .besteht

/-- Ein Bürge hat vor der Eröffnung 2000 und danach 3000 Euro gezahlt und kann voll Rückgriff nehmen: 5000 Euro, solange aber der Gläubiger selbst noch teilnimmt, nur 2000. Ein Mitschuldner, der im Innenverhältnis die Hälfte trägt, nur 2500. -/
theorem io_buerge_beispiele :
    ersatzCent 200000 300000 500000 false = 500000 ∧ ersatzCent 200000 300000 500000 true = 200000 ∧ ersatzCent 200000 300000 250000 false = 250000 ∧ ersatzCent 200000 0 500000 false = 200000 ∧ kuenftigerRegress true = .ausgeschlossen ∧ kuenftigerRegress false = .besteht := by
  decide

/-! ## Mehrere Schuldner (§ 18) -/

/-- § 18 Abs 1: Mit welchem Betrag der Gläubiger teilnimmt, in Cent: „den ganzen Betrag der zur Zeit der Eröffnung … noch ausständigen Forderung“. Zahlungen davor mindern ihn, Teilzahlungen Dritter danach nicht; ist er voll befriedigt, nimmt er nicht mehr teil.
    * @key p18/abs1 -/
def teilnahmeCent (forderung gezahltVorher gezahltNachher : Nat) : Nat :=
  let offen := forderung - gezahltVorher
  if offen ≤ gezahltNachher then 0 else offen

/-- § 18 Abs 1: Was er aus der Masse bekommt, in Cent: die Quote vom Teilnahmebetrag, aber zusammen mit den Teilzahlungen nie mehr als die ganze Forderung (RS0143818). `quote` in Zehntausendsteln.
    * @key p18/abs1 -/
def auszahlungCent (forderung gezahltVorher gezahltNachher quote : Nat) : Nat :=
  min (teilnahmeCent forderung gezahltVorher gezahltNachher * quote / 10000) (forderung - gezahltVorher - gezahltNachher)

/-- § 18 Abs 2: Der Überschuss, um den der Rückgriff nach allgemeinem Recht stattfindet, in Cent: was von der Quote übrig bleibt, wenn der Gläubiger voll befriedigt ist. Nimmt er nicht mehr teil, weil ein Dritter schon alles gezahlt hat, fällt bei ihm keine Quote an und es gibt keinen Überschuss; der Bürge nimmt dann selbst teil (`ersatzCent`).
    * @key p18/abs2 -/
def ueberschussCent (forderung gezahltVorher gezahltNachher quote : Nat) : Nat :=
  teilnahmeCent forderung gezahltVorher gezahltNachher * quote / 10000 - (forderung - gezahltVorher - gezahltNachher)

/-- 10 000 Euro, Quote 20 Prozent. Der Bürge zahlt nach der Eröffnung 6000: Die Quote rechnet sich trotzdem von 10 000, der Gläubiger bekommt 2000. Zahlt der Bürge vorher, nur 800. Zahlt er danach 9000, bekommt der Gläubiger noch 1000, und 1000 sind Überschuss für den Rückgriff. Zahlt er alles, nimmt der Gläubiger nicht mehr teil, und es gibt keinen Überschuss. Letzte Zeile: 2000 vorher und 7500 danach gezahlt. -/
theorem io_solidarschuld_beispiele :
    teilnahmeCent 1000000 0 600000 = 1000000 ∧ auszahlungCent 1000000 0 600000 2000 = 200000 ∧ teilnahmeCent 1000000 600000 0 = 400000 ∧ auszahlungCent 1000000 600000 0 2000 = 80000 ∧
    auszahlungCent 1000000 0 900000 2000 = 100000 ∧ ueberschussCent 1000000 0 900000 2000 = 100000 ∧ ueberschussCent 1000000 0 600000 2000 = 0 ∧ teilnahmeCent 1000000 0 1000000 = 0 ∧ teilnahmeCent 1000000 0 999999 = 1000000 ∧ auszahlungCent 1000000 0 1000000 2000 = 0 ∧ ueberschussCent 1000000 0 1000000 2000 = 0 ∧ ueberschussCent 1000000 0 999999 2000 = 199999 ∧
    auszahlungCent 1000000 200000 750000 2000 = 50000 ∧ ueberschussCent 1000000 200000 750000 2000 = 110000 := by
  decide

/-- Der Gläubiger bekommt insgesamt nie mehr als seine Forderung. -/
theorem nie_mehr_als_die_forderung (f v n q : Nat) (hv : v + n ≤ f) : v + n + auszahlungCent f v n q ≤ f := by
  unfold auszahlungCent; omega

/-! ## Sicherheiten von Gesellschaftern (§ 18a) -/

/-- § 18a: Liegen die Voraussetzungen des § 16 EKEG vor, kann der Gläubiger nur den Ausfall geltend machen, solange dieser nicht feststeht den mutmaßlichen, in Cent. `ausSicherheit`: was er aus der Sicherheit des Gesellschafters bekommen hat oder voraussichtlich bekommt.
    * @key p18a/t1 -/
def ausfallCent (paragraph16EKEG : Bool) (forderung ausSicherheit : Nat) : Nat := if paragraph16EKEG then forderung - ausSicherheit else forderung

/-- Ausfall mit und ohne die Voraussetzungen des § 16 EKEG. -/
theorem io_ausfall_beispiele : ausfallCent true 1000000 700000 = 300000 ∧ ausfallCent true 1000000 1200000 = 0 ∧ ausfallCent true 1000000 0 = 1000000 ∧ ausfallCent false 1000000 700000 = 1000000 := by decide

end AustrianLawLean.IO.ForderungenMitverpflichtete
