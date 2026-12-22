import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.MRG.Verfahren

/-!
# Vorkaufsrecht und Differenzbetrag der Bauvereinigung (§§ 15g, 15i WGG)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, WGG (Gesetzesnummer `10011509`): § 15g (`NOR40216881`), § 15i (`NOR40244836`) sowie die Vorfassung des § 15g (`NOR40177556`).

Zitate:
* **§ 15g WGG:**
  * § 15g Abs 1 Satz 1: „Der Bauvereinigung steht im Fall einer nachträglichen Übertragung von Wohnungen und Geschäftsräumlichkeiten gemäß § 15b in das Eigentum (Miteigentum, Wohnungseigentum) ein Vorkaufsrecht zu, das im Grundbuch einzuverleiben ist und dessen Rechtsfolgen im Kaufvertrag zu erläutern sind.“
  * § 15g Abs 1 Satz 2: „Das Vorkaufsrecht zum Kaufpreis gemäß Abs. 2 Z 2 darf ohne Zustimmung der Bauvereinigung binnen fünfzehn Jahren nach Abschluss des Kaufvertrages nicht gelöscht werden.“
  * § 15g Abs 1 Satz 3: „Es erlischt entweder nach Leistung des Differenzbetrages gemäß Abs. 2 oder spätestens nach fünfzehn Jahren.“
  * § 15g Abs 2 Satz 1: „Der Eigentümer hat im Fall einer (Weiter-)Übertragung binnen fünfzehn Jahren nach Abschluss des Kaufvertrages den Differenzbetrag, der sich aus dem Vergleich“
  * § 15g Abs 2 Z 1: „des dem Käufer bekanntzugebenden Verkehrswerts im Zeitpunkt des schriftlichen Angebots der Bauvereinigung gemäß § 15e Abs. 1 oder § 15c lit. b (des vom Gericht ermittelten Verkehrswerts gemäß § 15d Abs. 2) mit“
  * § 15g Abs 2 Z 2: „dem vereinbarten (§ 15d Abs. 1) oder festgesetzten (§ 15d Abs. 2 und § 15e Abs. 2) Kaufpreis ergibt, an die Bauvereinigung zu leisten.“
  * § 15g Abs 2 Schlussteil: „Bei nachträglicher Übertragung in das Eigentum (Miteigentum, Wohnungseigentum) gemäß § 15b, auf welche die Vorschriften der § 15c bis § 15f nicht anwendbar sind, ist unter Z 1 der dem Käufer bekanntzugebende Verkehrswert im Zeitpunkt des Abschlusses des Kaufvertrages zu verstehen, sowie unter Z 2 der vereinbarte Kaufpreis.“
  * § 15g Abs 3 Satz 1: „Als (Weiter-)Übertragung gemäß Abs. 1 und 2 gelten alle Rechtsgeschäfte unter Lebenden, ausgenommen die Übertragung des Eigentums oder des Mindestanteils oder des Anteils am Mindestanteil (§ 5 WEG 2002) an den Ehegatten, den eingetragenen Partner, Verwandte in gerader Linie, einschließlich der Wahlkinder oder Geschwister, sowie den Lebensgefährten.“
  * § 15g Abs 3 Satz 2: „Lebensgefährte im Sinne dieser Bestimmung ist, wer mit dem veräußernden Wohnungseigentümer seit mindestens drei Jahren in der Wohnung in einer in wirtschaftlicher Hinsicht gleich einer Ehe oder eingetragenen Partnerschaft eingerichteten Haushaltsgemeinschaft lebt.“
  * § 15g Abs 4: „Einwendungen gegen die Höhe des dem Differenzbetrag gem. § 15g Abs. 2 zugrunde gelegten Verkehrswerts gem. § 15g Abs. 2 Z 1 sind binnen sechs Monaten nach dessen Vorschreibung gerichtlich (Gemeinde, § 39 MRG) geltend zu machen.“
* **§ 15i WGG:**
  * § 15i Abs 1 Satz 1: „Der Bauvereinigung steht im Fall einer Übertragung von Wohnungen und Geschäftsräumlichkeiten gemäß den §§ 15 und 15a in das Eigentum (Miteigentum, Wohnungseigentum) ein Vorkaufsrecht zu, das im Grundbuch einzuverleiben ist und dessen Rechtsfolgen im Kaufvertrag zu erläutern sind.“
  * § 15i Abs 1 Satz 2: „Das Vorkaufsrecht zum Kaufpreis gemäß Abs. 2 Z 2 darf ohne Zustimmung der Bauvereinigung binnen fünfzehn Jahren nach Abschluss des Kaufvertrages nicht gelöscht werden.“
  * § 15i Abs 1 Satz 3: „Es erlischt entweder nach Leistung des Differenzbetrages gemäß Abs. 2 oder spätestens nach fünfzehn Jahren.“
  * § 15i Abs 2 Satz 1: „Der Eigentümer hat im Fall einer (Weiter-)Übertragung binnen fünfzehn Jahren nach Abschluss des Kaufvertrages den Differenzbetrag, der sich aus dem Vergleich“
  * § 15i Abs 2 Z 1: „des dem Käufer bekanntzugebenden Verkehrswerts im Zeitpunkt des Vertragsabschlusses (des vom Gericht ermittelten Verkehrswerts gemäß § 15a Abs. 2) mit“
  * § 15i Abs 2 Z 2: „dem gemäß § 15 oder § 15a vereinbarten oder gemäß § 15a Abs. 2 festgesetzten Kaufpreis ergibt, an die Bauvereinigung zu leisten.“
  * § 15i Abs 3 Satz 1: „Als (Weiter-)Übertragung gemäß Abs. 1 und 2 gelten alle Rechtsgeschäfte unter Lebenden, ausgenommen die Übertragung des Eigentums oder des Mindestanteils oder des Anteils am Mindestanteil (§ 5 WEG 2002) an den Ehegatten, den eingetragenen Partner, Verwandte in gerader Linie, einschließlich der Wahlkinder oder Geschwister, sowie den Lebensgefährten.“
  * § 15i Abs 3 Satz 2: „Lebensgefährte im Sinne dieser Bestimmung ist, wer mit dem veräußernden Wohnungseigentümer seit mindestens drei Jahren in der Wohnung in einer in wirtschaftlicher Hinsicht gleich einer Ehe oder eingetragenen Partnerschaft eingerichteten Haushaltsgemeinschaft lebt.“
  * § 15i Abs 4: „Einwendungen gegen die Höhe des dem Differenzbetrag gemäß Abs. 2 zugrunde gelegten Verkehrswerts gemäß Abs. 2 Z 1 sind binnen sechs Monaten nach dessen Vorschreibung gerichtlich (Gemeinde, § 39 MRG) geltend zu machen.“

## Übergangsrecht (§ 39, `NOR40268886`)

Die Inkrafttretensdaten stehen in den Metadaten der RIS-Dokumente: § 15g idF BGBl. I Nr. 157/2015 ab 1. Jänner 2016 (`NOR40177556`), § 15g idF BGBl. I Nr. 85/2019 ab 1. August 2019, § 15i idF BGBl. I Nr. 88/2022 ab 1. Juli 2022. Für § 15g am 31. Dezember 2015 und für § 15i am 30. Juni 2022 führt das RIS keine Fassung (abgefragt am 22. Dezember 2026).

* **§ 39 WGG:**
  * § 39 Abs 34: „§ 14d Abs. 5 und § 15g in der Fassung BGBl. I Nr. 157/2015 sind anzuwenden, wenn nach dem 31. Dezember 2015 ein Antrag auf nachträgliche Übertragung in das Wohnungseigentum gemäß § 15e gestellt oder ein Anbot der Bauvereinigung gemäß § 15c lit. b gelegt worden ist.“
  * § 39 Abs 36 Satz 4: „§ 15g idF BGBl. I Nr. 85/2019 ist anzuwenden, wenn nach dessen Inkrafttreten ein Antrag auf nachträgliche Übertragung in das Wohnungseigentum gemäß § 15e gestellt oder ein Angebot der Bauvereinigung gelegt worden ist.“
  * § 39 Abs 38: „§ 15i idF BGBl. I Nr. 88/2022 ist anzuwenden, wenn nach dessen Inkrafttreten ein Kaufvertrag gemäß § 15 oder § 15a abgeschlossen worden ist.“
* **Vorfassung des § 15g** (idF BGBl. I Nr. 157/2015): wie die geltende, aber zehn statt fünfzehn Jahre:
  * § 15g Abs 1 Satz 2: „Das Vorkaufsrecht zum Kaufpreis gemäß Abs. 2 Z 2 darf ohne Zustimmung der Bauvereinigung binnen zehn Jahren nach Abschluss des Kaufvertrages nicht gelöscht werden.“
  * § 15g Abs 1 Satz 3: „Es erlischt entweder nach Leistung des Differenzbetrages gemäß Abs. 2 oder spätestens nach zehn Jahren.“

## Rechtsprechung

Abgefragt am 22. Dezember 2026 (RIS Justiz): „WGG §15g“ (1 Treffer), „WGG §15i“ (0). 0 Treffer heißt nicht, dass es keine Rechtsprechung gibt. VwGH und VfGH nicht abgefragt.

Gerechnet:
* OGH **RS0131375** (`ECLI:AT:OGH0002:2017:RS0131375`, 5Ob27/17g; 2017-04-04): »Ein Vorkaufsrecht nach § 15g WGG kann sich immer nur auf Anteile derjenigen Liegenschaft erstrecken, auf der die Baulichkeit errichtet ist« (`VorkaufsrechtDifferenzbetrag.erstrecktSich`; schließt andere Anteile aus, sagt aber nichts Hinreichendes.)

## Spannungen

**Wortlautfragen:**
* Abs 2 Satz 1 verlangt den Differenzbetrag bei jeder (Weiter-)Übertragung binnen fünfzehn Jahren, Abs 1 Satz 3 lässt das Vorkaufsrecht nach der Leistung erlöschen; ob eine zweite Übertragung erneut zahlungspflichtig ist, sagt der Text nicht.
* Abs 3 bestimmt, was bei Rechtsgeschäften unter Lebenden als Weiterübertragung gilt; über Erwerbe von Todes wegen sagt er nichts.
* „Verwandte in gerader Linie, einschließlich der Wahlkinder oder Geschwister“: gelesen als Aufzählung mit Wahlkindern und Geschwistern.

## Befunde

* **Frist nach dem Antragstag (`grenztage_antrag`, `grenztag_zehn`):** Ab Antrag oder Angebot vom 1. August 2019 fünfzehn, davor seit 1. Jänner 2016 zehn Jahre; für frühere Anträge ordnet weder Abs 34 noch Abs 36 den § 15g an, und § 15i gilt nur für Kaufverträge ab 1. Juli 2022.

* **Zwei Bezugszeitpunkte (`wertzeitpunkt_unterscheidet_die_faelle`):** Bei § 15g mit anwendbaren §§ 15c bis 15f zählt der Verkehrswert beim Angebot, sonst und bei § 15i beim Vertragsabschluss.
* **Ende (`nach_fuenfzehn_jahren_kein_betrag`):** Nach fünfzehn Jahren ordnet Abs 2 keinen Differenzbetrag an.

**Annahmen:** Ein Antrag oder Angebot am 1. August 2019 und ein Kaufvertrag am 1. Juli 2022 gelten als „nach“ dem Inkrafttreten (die Novelle gilt ab Tagesbeginn; Lesart). Beträge in Cent; liegt der Verkehrswert nicht über dem Kaufpreis, ist der Differenzbetrag null. Fünfzehn Jahre und drei Jahre sind Zeitablauf (keine Verschiebung). Die Einwendungsfrist des Abs 4 rückt nach der Verfahrens- oder der Zivilrechtsregel; wo beide verschiedene Tage geben, bleibt das Ende offen. Ob ein Verkehrswert gerichtlich ermittelt wurde, ist Eingabe.

## Mutationstest

`tools/mutiere.py`, `-j 2`, 22. Dezember 2026: 113 Mutanten, 87 gültig, 87 getötet, 0 überlebt, 26 ungültig. `fristEnde` und `einwendungRechtzeitig` haben keinen gültigen Mutanten.

## Nicht modelliert

* Die Voraussetzungen der Übertragung selbst (§§ 15, 15a, 15b bis 15f; siehe `WGG.Eigentum` und `WGG.WohnungseigentumPreis`), der Grundbuchsakt und die Löschung nach Ablauf.

* Ob und wie ein Vorkaufsrecht vor dem 1. Jänner 2016 (nachträgliche Übertragung) oder vor dem 1. Juli 2022 (§§ 15, 15a) aus anderen Vorschriften oder Verträgen bestand.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 15g, 15i WGG, OGH RS0131375 | `wertzeitpunkt_unterscheidet_die_faelle`, `differenz_null_genau_ohne_wertsteigerung`, `nach_fristende_kein_betrag`, `lebensgefaehrte_grenzen`, `grenztag_fuenfzehn`, `grenztag_zehn`, `grenztage_antrag`

namespace AustrianLawLean.WGG.VorkaufsrechtDifferenzbetrag

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Ende Fristkalender argKalender)
open AustrianLawLean.MRG.Verfahren (endeZpoOderZivil)

/-! ## Gemeinsamer Baustein: §§ 15g und 15i -/

/-- Wie das Eigentum erworben wurde. § 15g Abs 1 betrifft die nachträgliche Übertragung nach § 15b (anwendbar15cBis15f: ob die §§ 15c bis
    15f auf sie anwendbar sind, § 15g Abs 2 Schlussteil; antragOderAngebot: Tag des Antrags nach § 15e oder des Angebots der Bauvereinigung,
    § 39 Abs 34 und Abs 36 Satz 4), § 15i Abs 1 die Übertragung nach §§ 15 und 15a. -/
inductive Erwerb where
  | nachtraeglich15b (anwendbar15cBis15f : Bool) (antragOderAngebot : Datum)
  | sofort15oder15a
  | sonstiger
  deriving DecidableEq, Repr

/-- Die Bestimmung, die das Vorkaufsrecht gibt. -/
inductive Bestimmung where
  | p15g
  | p15i
  deriving DecidableEq, Repr

/-! ## Übergangsrecht (§ 39) -/

/-- § 39 Abs 34: „nach dem 31. Dezember 2015“ (Antrag oder Angebot), § 15g idF BGBl. I Nr. 157/2015. -/
def inkrafttreten157von2015 : Datum := ⟨2016, 1, 1⟩

/-- § 39 Abs 36: Inkrafttreten der Novelle BGBl. I Nr. 85/2019 (RIS-Metadaten). -/
def inkrafttreten85von2019 : Datum := ⟨2019, 8, 1⟩

/-- § 39 Abs 38: Inkrafttreten der Novelle BGBl. I Nr. 88/2022 (RIS-Metadaten). -/
def inkrafttreten88von2022 : Datum := ⟨2022, 7, 1⟩

/-- § 15g Abs 1 Satz 1 und § 15i Abs 1 Satz 1 mit § 39 Abs 34, Abs 36 Satz 4 und Abs 38: welche Bestimmung der Bauvereinigung ein
    Vorkaufsrecht gibt; abschluss ist der Tag des Kaufvertrages. § 15g nur bei Antrag oder Angebot ab 1. Jänner 2016, § 15i nur bei
    Kaufvertrag ab 1. Juli 2022. Sonst geben die beiden Bestimmungen nichts an (none; kein Nein zu anderen Rechten).

    @key p15g/abs1/satz1 p15i/abs1/satz1 p39/abs38 -/
def vorkaufsrechtNach : Erwerb → Datum → Option Bestimmung
  | .nachtraeglich15b _ antrag, _ => if Datum.le inkrafttreten157von2015 antrag then some .p15g else none
  | .sofort15oder15a, abschluss => if Datum.le inkrafttreten88von2022 abschluss then some .p15i else none
  | .sonstiger, _ => none

/-- § 15g Abs 1 Satz 1 und § 15i Abs 1 Satz 1: Das Vorkaufsrecht ist im Grundbuch einzuverleiben und seine Rechtsfolgen sind im
    Kaufvertrag zu erläutern. -/
def pflichtenErfuellt (e : Erwerb) (abschluss : Datum) (einverleibt erlaeutert : Bool) : Option Bool :=
  (vorkaufsrechtNach e abschluss).map fun _ => einverleibt && erlaeutert

/-- Die Dauer in Jahren: fünfzehn; bei § 15g mit Antrag oder Angebot vor dem 1. August 2019 zehn (Vorfassung BGBl. I Nr. 157/2015);
    ohne Vorkaufsrecht keine Zahl.

    @key p39/abs36/satz4 -/
def fristJahre (e : Erwerb) (abschluss : Datum) : Option Nat :=
  (vorkaufsrechtNach e abschluss).map fun _ => match e with
    | .nachtraeglich15b _ antrag => if Datum.le inkrafttreten85von2019 antrag then 15 else 10
    | _ => 15

/-- RS0131375 (zu § 15g): Das Vorkaufsrecht erstreckt sich nur auf Anteile der Liegenschaft mit der Baulichkeit der übertragenen
    Objekte. Ob es sich auf solche Anteile erstreckt, sagt der Rechtssatz nicht; er schließt nur andere aus. -/
def erstrecktSich (anteilDerLiegenschaftMitBaulichkeit : Bool) : Wertung :=
  if anteilDerLiegenschaftMitBaulichkeit then .offen else .nein

/-! ## § 15g Abs 1 und § 15i Abs 1: Löschung und Erlöschen -/

/-- Das Ende der Frist (`fristJahre`) ab Abschluss des Kaufvertrages: Zeitablauf, kein Handeln, keine Verschiebung. -/
def fristEnde (e : Erwerb) (abschluss : Datum) : Option Datum := (fristJahre e abschluss).map (Datum.plusJahre abschluss)

/-- § 15g Abs 1 Satz 3, § 15i Abs 1 Satz 3: Das Vorkaufsrecht erlischt nach Leistung des Differenzbetrages oder spätestens nach der Frist
    (am letzten Tag besteht es noch); ohne Vorkaufsrecht keine Antwort (none).

    @key p15g/abs1/satz3 p15i/abs1/satz3 -/
def erloschen (e : Erwerb) (abschluss heute : Datum) (differenzbetragGeleistet : Bool) : Option Bool :=
  (fristEnde e abschluss).map fun ende => differenzbetragGeleistet || Datum.lt ende heute

/-- § 15g Abs 1 Satz 2, § 15i Abs 1 Satz 2: Ohne Zustimmung der Bauvereinigung darf das Vorkaufsrecht binnen der Frist nicht gelöscht
    werden; nach geleistetem Differenzbetrag ist es erloschen (Satz 3), dann sagt Satz 2 nichts mehr. Sonst sagt der Satz nichts (offen).

    @key p15g/abs1/satz2 p15i/abs1/satz2 -/
def loeschungZulaessig (e : Erwerb) (abschluss heute : Datum) (zustimmungBauvereinigung differenzbetragGeleistet : Bool) : Wertung :=
  match fristEnde e abschluss with
  | some ende => if !zustimmungBauvereinigung && !differenzbetragGeleistet && Datum.le heute ende then .nein else .offen
  | none => .offen

/-! ## § 15g Abs 2 und § 15i Abs 2: Differenzbetrag -/

/-- Die Verkehrswerte und der Kaufpreis in Cent. vomGericht ist der vom Gericht ermittelte Verkehrswert (§ 15d Abs 2 bzw. § 15a Abs 2),
    kaufpreisCent der vereinbarte oder festgesetzte Preis. -/
structure Werte where
  beiAngebotCent : Option Nat
  beiVertragsabschlussCent : Option Nat
  vomGerichtCent : Option Nat
  kaufpreisCent : Nat
  deriving Repr

/-- Der Zeitpunkt, auf den der Verkehrswert bezogen ist. -/
inductive Wertzeitpunkt where
  | angebot
  | vertragsabschluss
  deriving DecidableEq, Repr

/-- § 15g Abs 2 Z 1 mit Schlussteil und § 15i Abs 2 Z 1: Bezugszeitpunkt des Verkehrswerts: beim Erwerb nach § 15b mit anwendbaren §§ 15c
    bis 15f das schriftliche Angebot (§ 15e Abs 1 oder § 15c lit b), sonst bei § 15b und bei §§ 15, 15a der Vertragsabschluss.

    @key p15g/abs2/z1 p15g/abs2/s1 p15i/abs2/z1 -/
def wertzeitpunkt : Erwerb → Option Wertzeitpunkt
  | .nachtraeglich15b true _ => some .angebot
  | .nachtraeglich15b false _ | .sofort15oder15a => some .vertragsabschluss
  | .sonstiger => none

/-- § 15g Abs 2 Z 1 und § 15i Abs 2 Z 1: der maßgebliche Verkehrswert; der vom Gericht ermittelte tritt an die Stelle. -/
def verkehrswert (e : Erwerb) (w : Werte) : Option Nat :=
  match wertzeitpunkt e with
  | none => none
  | some z =>
    match w.vomGerichtCent with
    | some g => some g
    | none => match z with
      | .angebot => w.beiAngebotCent
      | .vertragsabschluss => w.beiVertragsabschlussCent

/-- § 15g Abs 2 und § 15i Abs 2: Differenzbetrag in Cent: Verkehrswert abzüglich Kaufpreis (Z 2), nie unter null; ohne Verkehrswert oder
    außerhalb beider Bestimmungen keine Zahl.

    @key p15g/abs2/satz1 p15g/abs2/z2 p15i/abs2/satz1 p15i/abs2/z2 -/
def differenzbetrag (e : Erwerb) (w : Werte) : Option Nat :=
  (verkehrswert e w).map fun v => v - w.kaufpreisCent

/-! ## § 15g Abs 3 und § 15i Abs 3: (Weiter-)Übertragung -/

/-- Art des Rechtsgeschäfts. -/
inductive Geschaeft where
  | unterLebenden
  | vonTodesWegen
  deriving DecidableEq, Repr

/-- § 15g Abs 3 Satz 1 und 2: der Erwerber bei der Weiterübertragung. Beim Lebensgefährten: Beginn der Haushaltsgemeinschaft, ob sie in der
    Wohnung besteht und ob sie wirtschaftlich gleich einer Ehe oder eingetragenen Partnerschaft eingerichtet ist (Wertung). -/
inductive Erwerber where
  | ehegatte
  | eingetragenerPartner
  | verwandtGeradeLinie
  | wahlkind
  | geschwister
  | lebensgefaehrte (seit : Datum) (inDerWohnung : Bool) (gleichEheEingerichtet : Wertung)
  | sonstiger
  deriving DecidableEq, Repr

/-- § 15g Abs 3 Satz 2, § 15i Abs 3 Satz 2: Lebensgefährte, wer seit mindestens drei Jahren in der Wohnung in einer wirtschaftlich gleich
    einer Ehe eingerichteten Haushaltsgemeinschaft lebt (drei Jahre als Zeitablauf, am dritten Jahrestag erfüllt).

    @key p15g/abs3/satz2 p15i/abs3/satz2 -/
def lebensgefaehrteErfuellt (seit uebertragung : Datum) (inDerWohnung : Bool) (gleichEheEingerichtet : Wertung) : Wertung :=
  if !inDerWohnung || !Datum.le (Datum.plusJahre seit 3) uebertragung then .nein else gleichEheEingerichtet

/-- § 15g Abs 3 Satz 1, § 15i Abs 3 Satz 1: die ausgenommene Übertragung an die genannten Angehörigen.

    @key p15g/abs3/satz1 p15i/abs3/satz1 -/
def ausgenommen (uebertragung : Datum) : Erwerber → Wertung
  | .ehegatte | .eingetragenerPartner | .verwandtGeradeLinie | .wahlkind | .geschwister => .ja
  | .lebensgefaehrte seit wohnung gleich => lebensgefaehrteErfuellt seit uebertragung wohnung gleich
  | .sonstiger => .nein

/-- § 15g Abs 3, § 15i Abs 3: Gilt das Geschäft als (Weiter-)Übertragung? Nur Rechtsgeschäfte unter Lebenden sind genannt; über Erwerbe von
    Todes wegen sagt die Definition nichts (offen). -/
def weiterUebertragung (g : Geschaeft) (an : Erwerber) (uebertragung : Datum) : Wertung :=
  match g with
  | .vonTodesWegen => .offen
  | .unterLebenden => Wertung.nicht (ausgenommen uebertragung an)

/-- Ergebnis der Prüfung der Leistungspflicht. -/
inductive Leistungspflicht where
  | leisten (cent : Nat)
  /-- Übertragung an einen Ausgenommenen. -/
  | ausgenommen
  /-- Außerhalb der Frist ordnet Abs 2 nichts an. -/
  | nichtAngeordnet
  /-- Der Text regelt den Fall nicht (etwa Erwerb von Todes wegen, Weiterübertragung nach bereits geleistetem Betrag). -/
  | nichtGeregelt
  | offen
  deriving DecidableEq, Repr

/-- § 15g Abs 2 mit Abs 3 und § 15i Abs 2 mit Abs 3: Wer im Fall einer (Weiter-)Übertragung binnen der Frist (`fristJahre`) nach Abschluss des
    Kaufvertrages wie viel an die Bauvereinigung zu leisten hat. Nach Leistung des Betrags erlischt das Vorkaufsrecht; ob eine weitere
    Übertragung dann erneut zahlungspflichtig ist, sagt der Text nicht.

    @key p15g/abs2/satz1 p15i/abs2/satz1 -/
def leistungspflicht (e : Erwerb) (w : Werte) (abschluss uebertragung : Datum) (g : Geschaeft) (an : Erwerber)
    (bereitsGeleistet : Bool) : Leistungspflicht :=
  match fristEnde e abschluss with
  | none => .nichtGeregelt
  | some ende =>
    if Datum.lt ende uebertragung then .nichtAngeordnet
    else match weiterUebertragung g an uebertragung with
      | .nein => .ausgenommen
      | .offen => if g == .vonTodesWegen then .nichtGeregelt else .offen
      | .ja =>
        if bereitsGeleistet then .nichtGeregelt
        else match differenzbetrag e w with
          | some c => .leisten c
          | none => .offen

/-! ## § 15g Abs 4 und § 15i Abs 4: Einwendungen gegen den Verkehrswert -/

/-- § 15g Abs 4, § 15i Abs 4: Einwendungen gegen die Höhe des Verkehrswerts sind binnen sechs Monaten nach dessen Vorschreibung gerichtlich
    (Gemeinde, § 39 MRG) geltend zu machen; ob die Fristverschiebung nach der Verfahrens- oder der Zivilrechtsregel gilt, bleibt offen.

    @key p15g/abs4 p15i/abs4 -/
def einwendungsEnde (k : Fristkalender) (vorschreibung : Datum) : Ende :=
  endeZpoOderZivil k (Datum.plusMonate vorschreibung 6)

/-- Ist die Einwendung am Tag gerichtlich rechtzeitig? -/
def einwendungRechtzeitig (k : Fristkalender) (vorschreibung gerichtlich : Datum) : Wertung :=
  (einwendungsEnde k vorschreibung).rechtzeitig (Datum.toTag gerichtlich)

/-! ## Sätze -/

/-- Ein Beispiel: Verkehrswert bei Angebot 300 000, bei Vertragsabschluss 250 000, Kaufpreis 220 000 Euro. -/
def musterWerte : Werte :=
  { beiAngebotCent := some 30000000, beiVertragsabschlussCent := some 25000000, vomGerichtCent := none, kaufpreisCent := 22000000 }

/-- § 15g mit §§ 15c bis 15f rechnet ab dem Angebot, § 15g sonst und § 15i ab Vertragsabschluss; der Gerichtswert tritt an die Stelle. -/
theorem wertzeitpunkt_unterscheidet_die_faelle :
    differenzbetrag (.nachtraeglich15b true ⟨2025, 1, 1⟩) musterWerte = some 8000000 ∧
    differenzbetrag (.nachtraeglich15b false ⟨2025, 1, 1⟩) musterWerte = some 3000000 ∧
    differenzbetrag .sofort15oder15a musterWerte = some 3000000 ∧
    differenzbetrag .sonstiger musterWerte = none ∧
    differenzbetrag .sofort15oder15a { musterWerte with vomGerichtCent := some 27000000 } = some 5000000 ∧
    differenzbetrag .sofort15oder15a { musterWerte with beiVertragsabschlussCent := none } = none ∧
    differenzbetrag (.nachtraeglich15b true ⟨2025, 1, 1⟩) { musterWerte with beiAngebotCent := none } = none := by decide

/-- Ein Differenzbetrag von null entsteht genau dann, wenn der Verkehrswert den Kaufpreis nicht übersteigt. -/
theorem differenz_null_genau_ohne_wertsteigerung (e : Erwerb) (w : Werte) (v : Nat) (h : verkehrswert e w = some v) :
    differenzbetrag e w = some 0 ↔ v ≤ w.kaufpreisCent := by
  simp only [differenzbetrag, h, Option.map_some, Option.some.injEq]
  omega

/-- Nach dem Fristende verlangt Abs 2 nie einen Differenzbetrag, unabhängig von Wert, Geschäft und Erwerber. -/
theorem nach_fristende_kein_betrag (e : Erwerb) (w : Werte) (abschluss uebertragung ende : Datum) (g : Geschaeft) (an : Erwerber)
    (b : Bool) (he : fristEnde e abschluss = some ende) (h : Datum.lt ende uebertragung = true) (c : Nat) :
    leistungspflicht e w abschluss uebertragung g an b ≠ .leisten c := by
  unfold leistungspflicht
  simp [he, h]

/-- Löschung ohne Zustimmung ist nur ausgeschlossen, solange das Recht nicht erloschen ist. -/
theorem loeschung_nein_nicht_erloschen (e : Erwerb) (abschluss heute : Datum) (z g : Bool)
    (h : loeschungZulaessig e abschluss heute z g = .nein) : erloschen e abschluss heute g = some false := by
  unfold loeschungZulaessig at h
  unfold erloschen
  cases he : fristEnde e abschluss with
  | none => simp [he] at h
  | some ende =>
    simp only [he] at h
    split at h
    · rename_i hc
      simp only [Bool.and_eq_true, Bool.not_eq_true'] at hc
      have hlt : Datum.lt ende heute = false := Datum.lt_eq_false_of_le ende heute hc.2
      rw [Option.map_some, hc.1.2, hlt]
      rfl
    · exact absurd h (by simp)

/-- Grenztage: Am letzten Tag der fünfzehn Jahre ist noch zu leisten und das Recht besteht, am Tag danach nicht. -/
theorem grenztag_fuenfzehn :
    leistungspflicht .sofort15oder15a musterWerte ⟨2026, 3, 10⟩ ⟨2041, 3, 10⟩ .unterLebenden .sonstiger false = .leisten 3000000 ∧
    leistungspflicht .sofort15oder15a musterWerte ⟨2026, 3, 10⟩ ⟨2041, 3, 11⟩ .unterLebenden .sonstiger false = .nichtAngeordnet ∧
    erloschen .sofort15oder15a ⟨2026, 3, 10⟩ ⟨2041, 3, 10⟩ false = some false ∧
    erloschen .sofort15oder15a ⟨2026, 3, 10⟩ ⟨2041, 3, 11⟩ false = some true ∧
    erloschen .sofort15oder15a ⟨2026, 3, 10⟩ ⟨2027, 1, 1⟩ true = some true ∧
    loeschungZulaessig .sofort15oder15a ⟨2026, 3, 10⟩ ⟨2041, 3, 10⟩ false false = .nein ∧
    loeschungZulaessig .sofort15oder15a ⟨2026, 3, 10⟩ ⟨2041, 3, 11⟩ false false = .offen ∧
    loeschungZulaessig .sofort15oder15a ⟨2026, 3, 10⟩ ⟨2030, 1, 1⟩ true false = .offen ∧
    loeschungZulaessig .sofort15oder15a ⟨2026, 3, 10⟩ ⟨2030, 1, 1⟩ false true = .offen := by decide +kernel

/-- Bei Antrag vom 31. Juli 2019 gilt die Vorfassung mit zehn Jahren: am zehnten Jahrestag noch, am Tag danach nicht. -/
theorem grenztag_zehn :
    leistungspflicht (.nachtraeglich15b true ⟨2019, 7, 31⟩) musterWerte ⟨2020, 3, 10⟩ ⟨2030, 3, 10⟩ .unterLebenden .sonstiger false
      = .leisten 8000000 ∧
    leistungspflicht (.nachtraeglich15b true ⟨2019, 7, 31⟩) musterWerte ⟨2020, 3, 10⟩ ⟨2030, 3, 11⟩ .unterLebenden .sonstiger false
      = .nichtAngeordnet ∧
    leistungspflicht (.nachtraeglich15b true ⟨2019, 8, 1⟩) musterWerte ⟨2020, 3, 10⟩ ⟨2030, 3, 11⟩ .unterLebenden .sonstiger false
      = .leisten 8000000 ∧
    erloschen (.nachtraeglich15b true ⟨2019, 7, 31⟩) ⟨2020, 3, 10⟩ ⟨2030, 3, 11⟩ false = some true ∧
    loeschungZulaessig (.nachtraeglich15b true ⟨2019, 7, 31⟩) ⟨2020, 3, 10⟩ ⟨2030, 3, 11⟩ false false = .offen := by decide +kernel

/-- Grenztage der Übergangsregeln: Antrag ab 1. Jänner 2016 (§ 15g) und Kaufvertrag ab 1. Juli 2022 (§ 15i). -/
theorem grenztage_antrag :
    vorkaufsrechtNach (.nachtraeglich15b true ⟨2015, 12, 31⟩) ⟨2016, 2, 1⟩ = none ∧
    vorkaufsrechtNach (.nachtraeglich15b true ⟨2016, 1, 1⟩) ⟨2016, 2, 1⟩ = some .p15g ∧
    fristJahre (.nachtraeglich15b false ⟨2019, 7, 31⟩) ⟨2019, 9, 1⟩ = some 10 ∧
    fristJahre (.nachtraeglich15b false ⟨2019, 8, 1⟩) ⟨2019, 9, 1⟩ = some 15 ∧
    vorkaufsrechtNach .sofort15oder15a ⟨2022, 6, 30⟩ = none ∧ vorkaufsrechtNach .sofort15oder15a ⟨2022, 7, 1⟩ = some .p15i ∧
    leistungspflicht .sofort15oder15a musterWerte ⟨2015, 3, 10⟩ ⟨2020, 1, 1⟩ .unterLebenden .sonstiger false = .nichtGeregelt ∧
    erloschen .sofort15oder15a ⟨2015, 3, 10⟩ ⟨2020, 1, 1⟩ false = none ∧
    loeschungZulaessig .sofort15oder15a ⟨2015, 3, 10⟩ ⟨2020, 1, 1⟩ false false = .offen := by decide +kernel

/-- Ausgenommen ist jeder genannte Angehörige; der sonstige Erwerber nicht. -/
theorem angehoerige_ausgenommen :
    ∀ a ∈ [Erwerber.ehegatte, .eingetragenerPartner, .verwandtGeradeLinie, .wahlkind, .geschwister],
      leistungspflicht (.nachtraeglich15b true ⟨2025, 1, 1⟩) musterWerte ⟨2026, 3, 10⟩ ⟨2030, 5, 5⟩ .unterLebenden a false = .ausgenommen := by
  decide +kernel

/-- Lebensgefährte: drei Jahre am Tag genau erfüllt, einen Tag früher nicht; ohne Wohnung nicht; ungeklärte Wirtschaftsgemeinschaft offen. -/
theorem lebensgefaehrte_grenzen :
    ausgenommen ⟨2029, 4, 1⟩ (.lebensgefaehrte ⟨2026, 4, 1⟩ true .ja) = .ja ∧
    ausgenommen ⟨2029, 3, 31⟩ (.lebensgefaehrte ⟨2026, 4, 1⟩ true .ja) = .nein ∧
    ausgenommen ⟨2030, 1, 1⟩ (.lebensgefaehrte ⟨2026, 4, 1⟩ false .ja) = .nein ∧
    ausgenommen ⟨2030, 1, 1⟩ (.lebensgefaehrte ⟨2026, 4, 1⟩ true .offen) = .offen ∧
    leistungspflicht .sofort15oder15a musterWerte ⟨2026, 3, 10⟩ ⟨2030, 1, 1⟩ .unterLebenden
      (.lebensgefaehrte ⟨2026, 4, 1⟩ true .offen) false = .offen := by decide +kernel

/-- Die übrigen Ausgänge: von Todes wegen, nach Leistung, außerhalb der Bestimmungen, ohne Wert. -/
theorem leistung_uebrige_ausgaenge :
    leistungspflicht .sofort15oder15a musterWerte ⟨2026, 3, 10⟩ ⟨2030, 1, 1⟩ .vonTodesWegen .sonstiger false = .nichtGeregelt ∧
    leistungspflicht .sofort15oder15a musterWerte ⟨2026, 3, 10⟩ ⟨2030, 1, 1⟩ .unterLebenden .sonstiger true = .nichtGeregelt ∧
    leistungspflicht .sonstiger musterWerte ⟨2026, 3, 10⟩ ⟨2030, 1, 1⟩ .unterLebenden .sonstiger false = .nichtGeregelt ∧
    leistungspflicht .sofort15oder15a { musterWerte with beiVertragsabschlussCent := none } ⟨2026, 3, 10⟩ ⟨2030, 1, 1⟩
      .unterLebenden .sonstiger false = .offen ∧
    weiterUebertragung .vonTodesWegen .sonstiger ⟨2030, 1, 1⟩ = .offen ∧ erstrecktSich false = .nein ∧ erstrecktSich true = .offen := by
  decide +kernel

/-- Welche Bestimmung gilt und welche Pflichten: nur mit Einverleibung und Erläuterung. -/
theorem bestimmung_und_pflichten :
    vorkaufsrechtNach (.nachtraeglich15b true ⟨2025, 1, 1⟩) ⟨2025, 3, 1⟩ = some .p15g ∧
    vorkaufsrechtNach (.nachtraeglich15b false ⟨2025, 1, 1⟩) ⟨2025, 3, 1⟩ = some .p15g ∧
    vorkaufsrechtNach .sofort15oder15a ⟨2025, 3, 1⟩ = some .p15i ∧ vorkaufsrechtNach .sonstiger ⟨2025, 3, 1⟩ = none ∧
    pflichtenErfuellt .sofort15oder15a ⟨2025, 3, 1⟩ true true = some true ∧
    pflichtenErfuellt .sofort15oder15a ⟨2025, 3, 1⟩ false true = some false ∧
    pflichtenErfuellt .sofort15oder15a ⟨2025, 3, 1⟩ true false = some false ∧
    pflichtenErfuellt .sonstiger ⟨2025, 3, 1⟩ true true = none := by decide

/-- Sechs Monate: Vorschreibung 8. 5. 2026, Ende 9. 11. 2026 (der 8. 11. ist ein Sonntag). -/
theorem einwendung_fristen :
    einwendungsEnde (argKalender .offen) ⟨2026, 5, 8⟩ = .am (Datum.toTag ⟨2026, 11, 9⟩) ∧
    einwendungRechtzeitig (argKalender .offen) ⟨2026, 5, 8⟩ ⟨2026, 11, 9⟩ = .ja ∧
    einwendungRechtzeitig (argKalender .offen) ⟨2026, 5, 8⟩ ⟨2026, 11, 10⟩ = .nein ∧
    einwendungsEnde (argKalender .offen) ⟨2027, 3, 17⟩ = .am (Datum.toTag ⟨2027, 9, 17⟩) := by decide +kernel

end AustrianLawLean.WGG.VorkaufsrechtDifferenzbetrag
