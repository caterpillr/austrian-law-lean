import AustrianLawLean.LFG.Haftung

/-!
# Luftfahrtgesetz: Haftpflichtversicherung für Drohnen (§ 24j Abs 3, § 24f Abs 4, §§ 164, 166 LFG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Luftfahrtgesetz (LFG, Gesetzesnummer 10011306): § 24j (`NOR40280183`, gilt bis
30. März 2027; die Fassung ab 31. März 2027 `NOR40280187` ändert nur Abs 8, nicht die hier zitierten Absätze), § 24f (`NOR40280129`),
§ 164 (`NOR40236212`), § 166 (`NOR40078324`). Eine Abfrage mit `--datum 2030-01-01` liefert für § 164 und § 166 dieselben Dokumentnummern.

**Rahmen.** Für Drohnen im Sinn der Union (Verordnung (EU) 2019/947, Kategorien „offen“, „speziell“, „zulassungspflichtig“; nicht im RIS-Bundesrecht,
nicht modelliert) verweist § 24j Abs 3 LFG auf die Versicherungsbestimmungen der §§ 146 bis 168 und nimmt Drohnen der „offenen“ Kategorie aus, die nicht
registriert werden müssen. Für Klasse 1 und 2 (siehe `LFG.Betrieb`) gilt dasselbe über § 24f Abs 4 und § 24g Abs 2. Die Verordnung (EG) Nr. 785/2004
über Versicherungsanforderungen an Luftfahrtunternehmen und Luftfahrzeugbetreiber (in § 168 Abs 2 genannt) ist nicht modelliert.

Zitate:
* **§ 24j Abs 3 Satz 1 und 2 LFG:** „Die für Luftfahrzeuge geltenden Bestimmungen über die Versicherung und Haftung gemäß den §§ 146 bis 168 sind für
  unbemannte Luftfahrzeuge im Sinne der unionsrechtlichen Regelungen anzuwenden, insoweit nicht Unionsrecht gilt. Davon ausgenommen sind unbemannte
  Luftfahrzeuge der „offenen“ Kategorie, für deren Betrieb keine Registrierung gemäß Art. 14 Abs. 5 lit. a der Durchführungsverordnung (EU) 2019/947
  erforderlich ist.“
* **§ 24j Abs 3 Satz 4 und 5 LFG:** „Der Betreiber oder die Betreiberin (§ 13 sinngemäß) ist dafür verantwortlich, dass jedes von ihm bzw. ihr betriebene
  unbemannte Luftfahrzeug ordnungsgemäß versichert ist. Bei unbemannten Luftfahrzeugen der „offenen“ sowie der „speziellen“ Kategorie im Sinne der
  Durchführungsverordnung (EU) 2019/947 und beim Betrieb in Modellflugvereinigungen gemäß Artikel 16 der Durchführungsverordnung (EU) 2019/947 ist es
  zulässig, dass an Stelle einer Haftpflichtversicherung für jedes einzelne unbemannte Luftfahrzeug eine pauschale Haftpflichtversicherung für sämtliche
  von einem Betreiber oder einer Betreiberin betriebene unbemannte Luftfahrzeuge abgeschlossen werden kann.“
* **§ 24f Abs 4 Satz 1 LFG:** „Die Bestimmungen des § 13 und § 17 sowie die für Luftfahrzeuge geltenden Bestimmungen über die Haftung und Versicherung gemäß
  den §§ 146 bis 168 sind anzuwenden.“
* **§ 164 Abs 1 LFG:** „Der Halter eines Luftfahrzeugs oder eines selbständig im Fluge verwendbaren Luftfahrtgeräts hat zur Deckung der Schadenersatzansprüche
  von Personen oder wegen Sachen, die nicht im Luftfahrzeug oder im selbständig im Fluge verwendbaren Luftfahrtgerät befördert werden, eine
  Haftpflichtversicherung zumindest über die in § 151 vorgesehenen Beträge abzuschließen.“
* **§ 164 Abs 2 LFG:** „Der Halter eines Luftfahrzeugs oder eines selbständig im Fluge verwendbaren Luftfahrtgeräts hat zur Deckung der Schadenersatzansprüche
  der Fluggäste pro vorhandenen Passagierplatz eine Haftpflichtversicherung über eine Versicherungssumme von zumindest 250 000 SZR abzuschließen. Bei einem
  Luftfahrzeug oder einem selbständig im Fluge verwendbaren Luftfahrtgerät mit einem MTOM bis zu 2 700 kg muss die Versicherungssumme bei nichtgewerblichen
  Flügen zumindest 128 821 SZR betragen.“
* **§ 164 Abs 3 LFG:** „Eine Versicherungspflicht nach den Abs. 1 und 2 besteht nicht, wenn der Bund, ein Land, ein Gemeindeverband oder eine Ortsgemeinde mit
  mehr als 50 000 Einwohnern der Halter des Luftfahrzeugs oder des selbständig im Fluge verwendbaren Luftfahrtgeräts ist.“
* **§ 166 LFG:** „Der Geschädigte kann den ihm zustehenden Schadenersatzanspruch im Rahmen des betreffenden Versicherungsvertrags auch gegen den Versicherer
  geltend machen. Der Versicherer und der ersatzpflichtige Versicherte haften zur ungeteilten Hand.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "LFG §164" --gericht Justiz --text` (1 Rechtssatz), `"LFG §24j"` (Vwgh, Justiz): 0 Treffer.
* **OGH RS0128799** (7 Ob 232/12m, `ECLI:AT:OGH0002:2013:RS0128799`, Norm § 164 Abs 2 LFG): „Mangels Eigenschaft als Fluggast besteht der Flugschülerin
  gegenüber weder nach der Verordnung (EG) Nr 785/2004 noch nach § 164 Abs 2 LFG eine Versicherungspflicht.“ Der Rechtssatz betrifft eine Flugschülerin im
  Flugzeug; für Drohnen (niemand an Bord) hat er nur die Folge, dass § 164 Abs 2 mit null Passagierplätzen keine Summe verlangt (**Anwendung**).

## Annahmen (Lesart)

* **Drohne ohne Passagiere.** § 164 Abs 2 verlangt eine Summe „pro vorhandenen Passagierplatz“; ohne Platz ist die Mindestsumme null (`fluggastSumme`). Dass die
  Summe von 128 821 SZR im Satz 2 ebenfalls je Platz gemeint ist, ist **Lesart** (der Satz spricht von „der Versicherungssumme“ des Satzes 1).
* **Gemeindeverband ohne Einwohnerschwelle.** „mit mehr als 50 000 Einwohnern“ wird nach der Wortstellung nur auf die Ortsgemeinde bezogen (**Lesart**).
* **Einheit.** Beträge in SZR, wie im Gesetz; die Umrechnung in Euro (Parameter) steht in `LFG.Haftung`.

## Befunde

* `registrierung_zieht_versicherung_nach`: Wer als Betreiber nach Unionsrecht registriert sein muss, braucht eine Haftpflichtversicherung. Nur die „offene“
  Kategorie ohne Registrierungspflicht ist ausgenommen (`offen_ohne_registrierung_frei`); die Angabe der Polizzennummer bei der Registrierung
  (`LFG.Registrierung.voraussetzung`) kann deshalb nie ins Leere gehen.
* `mindestsumme_deckt_hoechstbetrag`: Die Mindestsumme für Drittschäden ist gleich dem Haftungshöchstbetrag des § 151. Wer nur die Mindestsumme versichert, ist für
  alles gedeckt, was er nach dem LFG höchstens schuldet (`deckung_reicht`), bei Schäden über dem Höchstbetrag haftet er nach dem LFG nicht weiter
  (andere Anspruchsgrundlagen, etwa gegen den Piloten nach ABGB, bleiben unberührt; **Lehre**, siehe `LFG.Haftung`).
* `versicherer_haftet_im_rahmen`: Der Geschädigte kann direkt den Versicherer klagen, aber nur bis zur Versicherungssumme (§ 166 „im Rahmen des
  betreffenden Versicherungsvertrags“); der Rest bleibt beim Halter.
* `bund_nicht_versicherungspflichtig`: Der Bund (etwa Bundesheer, Polizei) braucht keine Haftpflichtversicherung; seine Haftung ist zugleich unbegrenzt
  (`LFG.Haftung.bundesheer_ohne_grenze`).

## Nicht modelliert

* Der Inhalt des Versicherungsvertrags (Risikoausschlüsse, Obliegenheiten; siehe `VersVG`), der Versicherungsnachweis (§ 168), Anzeige von Beendigung und Unterbrechung des
  Versicherungsschutzes an die Austro Control GmbH (§ 167), Unionsrecht über Versicherungsanforderungen, die Umrechnung von SZR in Euro, die Mindestsumme für
  Fluggäste bei gewerblichen Flügen im Einzelnen und Haftungsgrenzen bei Betrieb im Ausland.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.LFG.Versicherung

/-! ## § 24j Abs 3: Versicherungspflicht der Betreiber -/

/-- Die Kategorie nach den unionsrechtlichen Regelungen (Parameter; die Kategorien selbst stehen im Unionsrecht). -/
inductive Kategorie where
  /-- „offene“ Kategorie. -/
  | offen
  /-- „spezielle“ Kategorie. -/
  | speziell
  /-- Zulassungspflichtige Kategorie. -/
  | zulassungspflichtig
  deriving DecidableEq, Repr

/-- Die Art der Drohne für die Versicherungspflicht. -/
inductive Drohnenart where
  /-- Klasse 1 (§ 24f; Abs 4 wendet §§ 146 bis 168 an). -/
  | klasse1
  /-- Klasse 2 (§ 24g Abs 2: sämtliche für Zivilluftfahrzeuge geltende Bestimmungen). -/
  | klasse2
  /-- Drohne im Sinn der unionsrechtlichen Regelungen: Kategorie und Registrierungspflicht des Betreibers nach Art 14 Abs 5 lit a (Parameter). -/
  | unionsrechtlich (kategorie : Kategorie) (registrierungspflichtig : Bool)
  deriving DecidableEq, Repr

/-- § 24j Abs 3 Satz 1 und 2, § 24f Abs 4, § 24g Abs 2 LFG: Besteht eine Pflicht zur Haftpflichtversicherung nach den §§ 146 bis 168? Ausgenommen ist nur
    eine Drohne der „offenen“ Kategorie, deren Betreiber nicht registriert werden muss. -/
def versicherungspflicht : Drohnenart → Bool
  | .klasse1 => true
  | .klasse2 => true
  | .unionsrechtlich k r => !(k == .offen && !r)

/-- Befund: Wer als Betreiber registriert sein muss, ist versicherungspflichtig, in jeder Kategorie. -/
theorem registrierung_zieht_versicherung_nach (k : Kategorie) :
    versicherungspflicht (.unionsrechtlich k true) = true := by
  cases k <;> decide

/-- Befund: Nur die „offene“ Kategorie ohne Registrierungspflicht ist von der Versicherungspflicht ausgenommen. -/
theorem offen_ohne_registrierung_frei (k : Kategorie) (r : Bool) :
    versicherungspflicht (.unionsrechtlich k r) = false ↔ k = .offen ∧ r = false := by
  cases k <;> cases r <;> decide

/-- § 24j Abs 3 Satz 5 LFG: Eine pauschale Haftpflichtversicherung für alle Drohnen eines Betreibers ist zulässig bei der „offenen“ und der „speziellen“
    Kategorie und beim Betrieb in Modellflugvereinigungen. -/
def pauschalZulaessig (k : Kategorie) (modellflugvereinigung : Bool) : Bool :=
  k == .offen || k == .speziell || modellflugvereinigung

/-! ## § 164: Mindestsummen -/

/-- Wer hält die Drohne (für § 164 Abs 3)? -/
inductive Halter where
  /-- Der Bund. -/
  | bund
  /-- Ein Land. -/
  | land
  /-- Ein Gemeindeverband. -/
  | gemeindeverband
  /-- Eine Ortsgemeinde mit der angegebenen Einwohnerzahl. -/
  | ortsgemeinde (einwohner : Nat)
  /-- Jeder andere Halter. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- § 164 Abs 3 LFG: Keine Versicherungspflicht, wenn der Bund, ein Land, ein Gemeindeverband oder eine Ortsgemeinde mit mehr als 50 000 Einwohnern der Halter
    ist. -/
def ausgenommen : Halter → Bool
  | .bund => true
  | .land => true
  | .gemeindeverband => true
  | .ortsgemeinde n => decide (50000 < n)
  | .sonstiger => false

/-- Die Mindestsumme einer Haftpflichtversicherung. -/
inductive Mindestsumme where
  /-- Keine Versicherungspflicht nach § 164. -/
  | keinePflicht
  /-- Mindestens so viele SZR. -/
  | mindestens (szr : Nat)
  deriving DecidableEq, Repr

/-- § 164 Abs 1 und 3 LFG: Mindestsumme zur Deckung von Drittschäden: die Beträge des § 151 (`LFG.Haftung.hoechstbetragSZR`), außer bei einem ausgenommenen Halter. -/
def mindestsumme (h : Halter) (g : Haftung.Geraet) : Mindestsumme :=
  if ausgenommen h then .keinePflicht else .mindestens (Haftung.hoechstbetragSZR g)

/-- Befund: Die Mindestsumme für Drittschäden ist der Haftungshöchstbetrag des § 151, wenn der Halter nicht ausgenommen ist. -/
theorem mindestsumme_deckt_hoechstbetrag (h : Halter) (g : Haftung.Geraet) (hh : ausgenommen h = false) :
    mindestsumme h g = .mindestens (Haftung.hoechstbetragSZR g) := by
  simp [mindestsumme, hh]

/-- Befund: Der Bund ist nicht versicherungspflichtig. -/
theorem bund_nicht_versicherungspflichtig (g : Haftung.Geraet) : mindestsumme .bund g = .keinePflicht := by
  simp [mindestsumme, ausgenommen]

/-- § 164 Abs 2 LFG: Mindestsumme je Passagierplatz in SZR: 250 000, bei MTOM bis 2 700 kg (2 700 000 g) und nichtgewerblichen Flügen 128 821 (Lesart, siehe Kopf). -/
def jePassagierplatz (mtomGramm : Nat) (gewerblich : Bool) : Nat :=
  if mtomGramm ≤ 2700000 && !gewerblich then 128821 else 250000

/-- § 164 Abs 2 LFG: Mindestsumme für Fluggäste bei plaetze Passagierplätzen. -/
def fluggastSumme (plaetze mtomGramm : Nat) (gewerblich : Bool) : Nat := plaetze * jePassagierplatz mtomGramm gewerblich

/-- Befund: Eine Drohne ohne Passagierplatz braucht keine Versicherungssumme für Fluggäste. -/
theorem drohne_ohne_fluggast (m : Nat) (g : Bool) : fluggastSumme 0 m g = 0 := by
  simp [fluggastSumme]

/-! ## § 166: Direktes Klagerecht -/

/-- § 166 LFG: Der Versicherer haftet dem Geschädigten im Rahmen des Versicherungsvertrags, also höchstens bis zur Versicherungssumme. -/
def versichererHaftet (schaden versicherungssumme : Nat) : Nat := min schaden versicherungssumme

/-- Der Teil des Schadens, den der Halter selbst trägt, wenn die Versicherung bis zur Versicherungssumme zahlt. -/
def restHalter (schaden versicherungssumme : Nat) : Nat := schaden - versichererHaftet schaden versicherungssumme

/-- Befund: Versicherer und Rest beim Halter ergeben den Schaden; der Versicherer zahlt nie mehr als die Versicherungssumme. -/
theorem versicherer_haftet_im_rahmen (schaden s : Nat) :
    versichererHaftet schaden s + restHalter schaden s = schaden ∧ versichererHaftet schaden s ≤ s := by
  simp only [restHalter, versichererHaftet]
  omega

/-- Befund: Ist die Versicherungssumme mindestens so hoch wie der Höchstbetrag, so deckt sie alles, was der Halter nach dem LFG höchstens schuldet. -/
theorem deckung_reicht (schaden hoechst s : Nat) (h : hoechst ≤ s) :
    Haftung.gesamthaftung schaden hoechst ≤ s := by
  unfold Haftung.gesamthaftung
  omega

/-! ## Beispiele -/

/-- Beispiele: jede Drohnenart und jeder Ausgang kommen vor. Klasse 1 und 2 sind immer versicherungspflichtig; eine Drohne der „offenen“ Kategorie ist ohne
    Registrierungspflicht frei, mit Registrierungspflicht nicht; in der „speziellen“ Kategorie besteht die Pflicht. Pauschalversicherung: erlaubt in „offen“
    und „speziell“, in der zulassungspflichtigen Kategorie nur in einer Modellflugvereinigung. -/
theorem versicherungspflicht_beispiele :
    versicherungspflicht .klasse1 = true ∧ versicherungspflicht .klasse2 = true ∧
    versicherungspflicht (.unionsrechtlich .offen false) = false ∧
    versicherungspflicht (.unionsrechtlich .offen true) = true ∧
    versicherungspflicht (.unionsrechtlich .speziell false) = true ∧
    versicherungspflicht (.unionsrechtlich .zulassungspflichtig false) = true ∧
    pauschalZulaessig .offen false = true ∧ pauschalZulaessig .speziell false = true ∧
    pauschalZulaessig .zulassungspflichtig false = false ∧ pauschalZulaessig .zulassungspflichtig true = true := by
  decide

/-- Beispiele zu § 164: 900 g Luftfahrtgerät eines Privaten: mindestens 500 000 SZR; dasselbe Gerät in der Hand des Bundes: keine Pflicht; Ortsgemeinde mit
    50 000 Einwohnern ist nicht ausgenommen (die Schwelle ist „mehr als“), mit 50 001 schon; Gemeindeverband ausgenommen. Fluggäste: ein Platz bei 1 500 kg nichtgewerblich 128 821 SZR, bei gewerblichem Flug 250 000 SZR. -/
theorem mindestsumme_beispiele :
    mindestsumme .sonstiger ⟨.luftfahrtgeraet, 1000, 900⟩ = .mindestens 500000 ∧
    mindestsumme .bund ⟨.luftfahrtgeraet, 1000, 900⟩ = .keinePflicht ∧
    mindestsumme (.ortsgemeinde 50000) ⟨.luftfahrtgeraet, 1000, 900⟩ = .mindestens 500000 ∧
    mindestsumme (.ortsgemeinde 50001) ⟨.luftfahrtgeraet, 1000, 900⟩ = .keinePflicht ∧
    mindestsumme .gemeindeverband ⟨.luftfahrtgeraet, 1000, 900⟩ = .keinePflicht ∧
    fluggastSumme 1 1500000 false = 128821 ∧ fluggastSumme 1 1500000 true = 250000 ∧
    fluggastSumme 4 6000000 false = 1000000 := by
  decide

/-- Beispiel zu § 166: Schaden 600 000, Versicherungssumme 500 000: der Versicherer haftet für 500 000, 100 000 bleiben beim Halter; ist der Schaden kleiner, haftet der
    Versicherer für den ganzen Schaden. -/
theorem direktanspruch_beispiel :
    versichererHaftet 600000 500000 = 500000 ∧ restHalter 600000 500000 = 100000 ∧
    versichererHaftet 80000 500000 = 80000 ∧ restHalter 80000 500000 = 0 := by
  decide

end AustrianLawLean.LFG.Versicherung
