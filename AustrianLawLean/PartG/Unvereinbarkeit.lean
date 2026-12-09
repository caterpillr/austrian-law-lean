import AustrianLawLean.Grundlagen.Datum

/-!
# Unvereinbarkeit und Transparenz für Regierungsmitglieder und Abgeordnete (§§ 2, 3, 6, 7 Unv-Transparenz-G)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Unvereinbarkeits- und Transparenz-Gesetz (Unv-Transparenz-G), BGBl. Nr. 330/1983: § 2 (`NOR40196829`), § 3 (`NOR12010552`),
§ 6 (`NOR40231908`), § 7 (`NOR40231909`). Eine Abfrage des ganzen Gesetzes mit `--datum 2030-01-01` liefert für alle Paragraphen dieselben Dokumentnummern; eine kundgemachte künftige
Fassung gibt es nicht. Das Gesetz ist Bundesrecht; seine Paragraphen sind zum Teil Verfassungsbestimmungen. Es steht in diesem Verzeichnis (`PartG`), weil es neben der Parteienfinanzierung
die Offenlegung der Einkünfte und Beteiligungen der Politikerinnen und Politiker regelt.

Zitate:
* **§ 2 Abs 1 Unv-Transparenz-G:** „Die Mitglieder der Bundesregierung, die Staatssekretäre, die Mitglieder der Landesregierungen (in Wien der Bürgermeister und die amtsführenden Stadträte), der Präsident des Nationalrates, die Obmänner der Klubs im Nationalrat (im Falle der Bestellung eines geschäftsführenden Obmannes dieser) und der Präsident des Rechnungshofes dürfen während ihrer Amtstätigkeit keinen Beruf mit Erwerbsabsicht ausüben.“
* **§ 2 Abs 2 Satz 2 Unv-Transparenz-G:** „Genehmigt der Ausschuß die Ausübung des Berufes unter Bedachtnahme auf die Gewährleistung einer objektiven und unbeeinflußten Amtsführung nicht, so ist die Ausübung des Berufes spätestens drei Monate nach einem solchen Beschluß des Ausschusses einzustellen.“
* **§ 3 Abs 1 Satz 2 Unv-Transparenz-G:** „Liegt eine Beteiligung, einschließlich der des Ehegatten, über 25 vH, so dürfen solchen Gesellschaften oder Unternehmen, 1. sofern es sich um Mitglieder der Bundesregierung oder um Staatssekretäre handelt, weder unmittelbar noch mittelbar Aufträge vom Bund und von der Kontrolle des Rechnungshofes gemäß Art. 126b B-VG unterliegenden Unternehmen, 2. sofern es sich um Mitglieder der Landesregierung handelt, weder unmittelbar noch mittelbar Aufträge vom betreffenden Land und von wegen einer finanziellen Beteiligung dieses Landes der Kontrolle des Rechnungshofes gemäß Art. 127 Abs. 3 B-VG unterliegenden Unternehmen erteilt werden.“
* **§ 3 Abs 3 Unv-Transparenz-G:** „In den Fällen der Abs. 1 und 2 kann für Mitglieder der Bundesregierung und für Staatssekretäre der Unvereinbarkeitsausschuß des Nationalrates (§ 6), für Mitglieder der Landesregierung der nach der Landesgesetzgebung zuständige Ausschuß des Landtages Ausnahmen zulassen, sofern durch geeignete Vorkehrungen die unbedenkliche Amtsführung sichergestellt ist.“
* **§ 6 Abs 2 Satz 1 Unv-Transparenz-G:** „Die Mitglieder des Nationalrates oder Bundesrates haben innerhalb eines Monats nach erfolgtem Eintritt in diesen Vertretungskörper dem Präsidenten des Vertretungskörpers unter Angabe, ob aus dieser Tätigkeit Vermögensvorteile erzielt werden, folgende Tätigkeiten zu melden“. **Letzter Satz von Abs 2:** „Bei Aufnahme einer der in den Z 1 bis 3 genannten Tätigkeiten nach erfolgtem Eintritt in den Vertretungskörper hat die Meldung innerhalb eines Monats nach Aufnahme der Tätigkeit zu erfolgen.“
* **§ 6 Abs 4 Satz 1 Unv-Transparenz-G:** „Die Mitglieder des Nationalrates oder Bundesrates haben bis zum 30. Juni des Folgejahres die durchschnittlichen monatlichen Bruttobezüge einschließlich von Sachbezügen eines Kalenderjahres aus den gemäß Abs. 2 Z 1 und Z 2 gemeldeten Tätigkeiten in der Form zu melden, dass sie angeben, in welche der in Abs. 5 angeführten Kategorien die Höhe der Einkommen gem. Abs. 2 Z 1 und Z 2 insgesamt fallen.“
* **§ 6 Abs 5 Unv-Transparenz-G:** „Bei Meldungen im Sinne des Abs. 4 ist die durchschnittliche monatliche Einkommenshöhe durch Angabe einer der folgenden Kategorien zu melden: 1. von 1 bis 1 150 Euro (Kategorie 1); 2. von 1 151 bis 4 000 Euro (Kategorie 2); 3. von 4 001 bis 8 000 Euro (Kategorie 3); 4. von 8 001 bis 12 000 Euro (Kategorie 4) und 5. über 12 000 Euro (Kategorie 5).“
* **§ 7 Abs 1 Unv-Transparenz-G:** „Der Unvereinbarkeitsausschuß hat innerhalb dreier Monate Beschluß zu fassen; er teilt seine Beschlüsse dem Präsidenten oder Vorsitzenden mit, der sie dem Vertretungskörper zur Kenntnis bringt.“
* **§ 7 Abs 3 Satz 3 und 4 Unv-Transparenz-G:** „Dazu hat er eine angemessene Frist zu setzen. Diese hemmt die Frist zur Beschlussfassung gemäß Abs. 1.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "Unv-Transparenz-G §2"`, `"… §3"` und `"… §6"`, je mit `--gericht Vfgh` und `--gericht Vwgh`: kein Treffer.

## Befunde

* **Die Einkommenskategorien lassen nach dem Wortlaut Lücken zwischen den ganzen Euro (`kategorie_luecke_cent`):** Die Kategorien sind in ganzen Euro angegeben („von 1 bis 1 150 Euro“, „von 1 151 bis 4 000 Euro“); ein durchschnittliches Monatseinkommen von 1 150,50 Euro liegt nach dem Wortlaut in keiner (Lesart; denkbar ist auch, die Kategorie 1 bis unter 1 151 Euro zu lesen). Das Modell rechnet deshalb in ganzen Euro; ein Einkommen von 0 Euro liefert keine Kategorie (`none`).
* **Die Kategorie wächst mit dem Einkommen (`kategorie_mono`):** Mehr Einkommen führt nie in eine niedrigere Kategorie.
* **Eine Beteiligung von genau 25 vH löst kein Auftragsverbot aus (`auftragsverbot_beispiele`):** Das Verbot gilt bei einer Beteiligung „über 25 vH“, gerechnet einschließlich des Ehegatten; wer allein 20 vH hält, der Ehegatte 6 vH, liegt darüber. Das Modell rechnet in Promille (ganzzahlig).
* **Das Auftragsverbot bleibt nur ohne Ausnahme (`auftragsverbot_beispiele`):** Der Ausschuss kann Ausnahmen zulassen (§ 3 Abs 3); mit der Zulassung ist die Rechtsfolge `ausnahmeZugelassen`, nicht „kein Verbot“.

## Nicht modelliert

* Alle weiteren Bestimmungen des Gesetzes (§§ 1a, 3a, 4, 5, 6a, 8 bis 14): Lobbyingverbot, Vermögensoffenlegung, Verbot leitender Stellungen, Mandatsverlust.
* Die Anzeige- und Genehmigungspflichten selbst: § 2 Abs 2 Satz 1 und Abs 3 (Anzeige des Berufs unverzüglich nach Amtsantritt, Genehmigung vor Beginn einer Berufstätigkeit), § 3 Abs 1 Satz 1 (Anzeige von Eigentum und Anteilsrechten bei Amtsantritt oder unverzüglich nach Erwerb),
  § 3 Abs 2 (sinngemäß für Aufträge an freiberuflich tätige Mitglieder), § 6 Abs 2 Inhalt der Meldung, § 6 Abs 4 Satz 2 (Kategorie im Jahr des Eintritts aus den vollen Monaten) und § 7 Abs 2 (Aufforderung, binnen drei Monaten Nachweis zu führen).
* Wer unter „Mitglieder der Bundesregierung“ usw. fällt; ob ein Beruf „mit Erwerbsabsicht“ ausgeübt wird (§ 2 Abs 4: Verwaltung eigenen Vermögens und Parteifunktionen gelten nicht als Beruf); die Genehmigung durch den Ausschuss.
* Die Berechnung der Fristen: Das Gesetz ordnet keine an. Monatsfristen rechnet das Modell mit `Datum.plusMonate` (Klemmregel), ohne Verschiebung auf einen Werktag.
* Die Hemmung nach § 7 Abs 3: `beschlussfrist` verlängert um die Dauer der gesetzten Frist (Lesart; „hemmt“ heißt hier: die Zeit zählt nicht mit).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.PartG.Unvereinbarkeit

open AustrianLawLean.Grundlagen

/-! ## Einkommenskategorien (§ 6 Abs 4 und 5) -/

/-- Die fünf Kategorien der durchschnittlichen monatlichen Einkommenshöhe (§ 6 Abs 5 Unv-Transparenz-G). -/
inductive Kategorie where
  | k1 | k2 | k3 | k4 | k5
  deriving DecidableEq, Repr

/-- Die Nummer der Kategorie (1 bis 5). -/
def Kategorie.nummer : Kategorie → Nat
  | .k1 => 1 | .k2 => 2 | .k3 => 3 | .k4 => 4 | .k5 => 5

/-- § 6 Abs 5 Unv-Transparenz-G: die Kategorie für ein durchschnittliches Monatseinkommen in ganzen Euro: 1 bis 1 150 (Kategorie 1), 1 151 bis 4 000 (2), 4 001 bis 8 000 (3), 8 001 bis 12 000 (4), über 12 000 (5);
    `none` bei 0 Euro (keine Kategorie nach dem Wortlaut, ein Einkommen unter „1 Euro“ ist nicht erfasst). -/
def kategorie (euro : Nat) : Option Kategorie :=
  if euro = 0 then none
  else if euro ≤ 1150 then some .k1
  else if euro ≤ 4000 then some .k2
  else if euro ≤ 8000 then some .k3
  else if euro ≤ 12000 then some .k4
  else some .k5

/-- § 6 Abs 4 Satz 1: das Fälligkeitsdatum der Meldung der Einkommenskategorie für das Kalenderjahr `j`: der 30. Juni des Folgejahres. -/
def einkommensmeldungFrist (j : Nat) : Datum := ⟨j + 1, 6, 30⟩

/-! ## Fristen (§ 2 Abs 2, § 6 Abs 2, § 7 Abs 1 und 3) -/

/-- § 6 Abs 2 Satz 1 und letzter Satz: Meldung innerhalb eines Monats nach Eintritt in den Vertretungskörper bzw. nach Aufnahme der Tätigkeit. -/
def meldefrist (ereignis : Datum) : Datum := ereignis.plusMonate 1

/-- § 2 Abs 2 Satz 2: Der Beruf ist spätestens drei Monate nach dem Beschluss, der die Ausübung nicht genehmigt, einzustellen. -/
def einstellenBis (beschluss : Datum) : Datum := beschluss.plusMonate 3

/-- § 7 Abs 1: Der Ausschuss hat innerhalb von drei Monaten Beschluss zu fassen (ab der Befassung, hier der Tag, von dem an die Frist läuft). -/
def beschlussfrist (befassung : Datum) : Datum := befassung.plusMonate 3

/-- § 7 Abs 3: Die vom Ausschuss gesetzte Frist für weitere Informationen (`tage` Tage) hemmt die Beschlussfrist: Das Modell verlängert sie um diese Tage (Lesart). -/
def beschlussfristMitHemmung (befassung : Datum) (tage : Nat) : Datum := (beschlussfrist befassung).plusTage tage

/-! ## Auftragsverbot (§ 3 Abs 1 und 3) -/

/-- Das Amt, das die Reichweite des Auftragsverbots bestimmt (§ 3 Abs 1 Z 1 und Z 2). -/
inductive Amt where
  | bundesregierung
  | landesregierung
  deriving DecidableEq, Repr

/-- Die Rechtsfolge einer Beteiligung nach § 3 Abs 1: kein Auftragsverbot, Verbot der Aufträge vom Bund (und Rechnungshof-kontrollierten Unternehmen), Verbot der Aufträge vom Land oder, bei zugelassener Ausnahme nach Abs 3, die Ausnahme. -/
inductive Auftragsverbot where
  | keinVerbot
  | verbotBund
  | verbotLand
  | ausnahmeZugelassen
  deriving DecidableEq, Repr

/-- § 3 Abs 1 Satz 2 und Abs 3: Beteiligung des Mitglieds und des Ehegatten zusammen in Promille (ganzzahlig, 250 Promille sind 25 vH); über 250 Promille besteht das Verbot für Aufträge vom Bund (Bundesregierung, Staatssekretäre) bzw. vom Land
    (Landesregierung); hat der Ausschuss eine Ausnahme zugelassen, `ausnahmeZugelassen`. Bei 250 Promille oder weniger: `keinVerbot`. -/
def auftragsverbot (amt : Amt) (eigenPromille ehegattePromille : Nat) (ausnahme : Bool) : Auftragsverbot :=
  if 250 < eigenPromille + ehegattePromille then
    if ausnahme then .ausnahmeZugelassen
    else match amt with
      | .bundesregierung => .verbotBund
      | .landesregierung => .verbotLand
  else .keinVerbot

/-! ## Sätze -/

/-- Die Nummer der Kategorie als Zahl (0 bei keiner Kategorie): Hilfsfunktion für `kategorie_mono`. -/
def kategorieNr (euro : Nat) : Nat :=
  if euro = 0 then 0 else if euro ≤ 1150 then 1 else if euro ≤ 4000 then 2 else if euro ≤ 8000 then 3
  else if euro ≤ 12000 then 4 else 5

/-- `kategorie` und `kategorieNr` stimmen überein: Liefert `kategorie` eine Kategorie, so ist ihre Nummer `kategorieNr`. -/
theorem kategorie_nummer (e : Nat) (k : Kategorie) (h : kategorie e = some k) : k.nummer = kategorieNr e := by
  unfold kategorie at h
  unfold kategorieNr
  by_cases h0 : e = 0
  · simp [h0] at h
  by_cases h1 : e ≤ 1150
  · simp [h0, h1] at h ⊢
    subst h; rfl
  by_cases h2 : e ≤ 4000
  · simp [h0, h1, h2] at h ⊢
    subst h; rfl
  by_cases h3 : e ≤ 8000
  · simp [h0, h1, h2, h3] at h ⊢
    subst h; rfl
  by_cases h4 : e ≤ 12000
  · simp [h0, h1, h2, h3, h4] at h ⊢
    subst h; rfl
  · simp [h0, h1, h2, h3, h4] at h ⊢
    subst h; rfl

/-- Mehr Einkommen führt nie in eine niedrigere Kategorie: Haben zwei positive Einkommen die Kategorien `k` und `k'`, so ist bei größerem Einkommen die Nummer nicht kleiner. -/
theorem kategorie_mono {a b : Nat} {k k' : Kategorie} (hab : a ≤ b) (ha : kategorie a = some k) (hb : kategorie b = some k') :
    k.nummer ≤ k'.nummer := by
  rw [kategorie_nummer a k ha, kategorie_nummer b k' hb]
  unfold kategorieNr
  repeat' split
  all_goals omega

/-- Die Kategoriegrenzen in ganzen Euro: 1 150 Euro Kategorie 1, 1 151 Euro Kategorie 2, 4 000 Euro Kategorie 2, 4 001 Euro Kategorie 3, 12 000 Euro Kategorie 4, 12 001 Euro Kategorie 5; 0 Euro keine Kategorie. -/
theorem kategorie_grenzen :
    kategorie 0 = none ∧ kategorie 1 = some .k1 ∧ kategorie 1150 = some .k1 ∧ kategorie 1151 = some .k2 ∧
    kategorie 4000 = some .k2 ∧ kategorie 4001 = some .k3 ∧ kategorie 8000 = some .k3 ∧ kategorie 8001 = some .k4 ∧
    kategorie 12000 = some .k4 ∧ kategorie 12001 = some .k5 := by
  decide

/-- Die Lücke zwischen den ganzen Euro: Ein Einkommen von 1 150,50 Euro (115 050 Cent) hat in ganzen Euro abgerundet die Kategorie 1, aufgerundet (1 151 Euro) die Kategorie 2; der Wortlaut entscheidet nicht (die Kategorien sind in ganzen Euro
    angegeben). -/
theorem kategorie_luecke_cent : kategorie (115050 / 100) = some .k1 ∧ kategorie (115050 / 100 + 1) = some .k2 := by
  decide

/-- Fristen: Eintritt in den Nationalrat am 31. Jänner 2027: Meldung bis 28. Februar 2027 (Klemmregel). Beschluss des Ausschusses, der einen Beruf nicht genehmigt, am 30. November 2026: einzustellen bis 28. Februar 2027. Befassung am 15. Dezember 2026:
    Beschluss binnen drei Monaten bis 15. März 2027, mit 14 Tagen Hemmung bis 29. März 2027. Die Meldung der Einkommenskategorie für 2026 ist bis 30. Juni 2027 fällig. -/
theorem fristen_beispiele :
    meldefrist ⟨2027, 1, 31⟩ = ⟨2027, 2, 28⟩ ∧ einstellenBis ⟨2026, 11, 30⟩ = ⟨2027, 2, 28⟩ ∧
    beschlussfrist ⟨2026, 12, 15⟩ = ⟨2027, 3, 15⟩ ∧ beschlussfristMitHemmung ⟨2026, 12, 15⟩ 14 = ⟨2027, 3, 29⟩ ∧
    einkommensmeldungFrist 2026 = ⟨2027, 6, 30⟩ := by
  decide +kernel

/-- Auftragsverbot: Bei 20 vH eigenen und 6 vH Beteiligung des Ehegatten (260 Promille, über 25 vH) gilt für ein Mitglied der Bundesregierung das Verbot der Aufträge vom Bund, für ein Mitglied der Landesregierung das der Aufträge vom Land;
    bei genau 25 vH kein Verbot; mit Ausnahme des Ausschusses die Ausnahme. Alle vier Ausgänge kommen vor. -/
theorem auftragsverbot_beispiele :
    auftragsverbot .bundesregierung 200 60 false = .verbotBund ∧
    auftragsverbot .landesregierung 200 60 false = .verbotLand ∧
    auftragsverbot .bundesregierung 200 50 false = .keinVerbot ∧
    auftragsverbot .bundesregierung 200 60 true = .ausnahmeZugelassen := by
  decide

end AustrianLawLean.PartG.Unvereinbarkeit
