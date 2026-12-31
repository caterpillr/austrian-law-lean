import AustrianLawLean.Grundlagen.Bundesland
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.EStG.Lohnsteuer
import AustrianLawLean.UStG.Steuersatz
import AustrianLawLean.NEHG.Literpreis
import AustrianLawLean.VersStG.Steuersatz
import AustrianLawLean.VersStG.Motorbezogen
import AustrianLawLean.NoVAG.Abgabe
import AustrianLawLean.GrStG.Steuer
import AustrianLawLean.HAG.Hundeabgabe
import AustrianLawLean.GemeindeAbg.Hundeabgabe
import AustrianLawLean.GemeindeAbg.Wasser
import AustrianLawLean.GemeindeAbg.Abfall
import AustrianLawLean.GemeindeAbg.Parkabgabe
import AustrianLawLean.WrParkG.Parkometer
import AustrianLawLean.ORFBeitrG.Beitragspflicht
import AustrianLawLean.TourismusAbg.Naechtigungsabgabe
import AustrianLawLean.Einfuhr.Einfuhrabgaben
import AustrianLawLean.BStMG.Vignette
import AustrianLawLean.GebG.Reisedokumente
import AustrianLawLean.ElAbgG.Abgabe
import AustrianLawLean.ErdgasAbgG.Abgabe

/-!
# Welche Abgaben treffen mich? Die Lebenslage eines Haushalts und die Liste ihrer Abgaben (Querschnitt)

Dieses Modul bringt nichts Neues aus dem Gesetz. Es führt die Rechenfunktionen der Module aus Ring 11 (AP 114
bis 129a) und der älteren Steuermodule an einer Stelle zusammen: Zu einer **Lebenslage** (`Lebenslage`: Wohnsitz
und Wohnform, Einkommen, Hund, Pkw, Urlaub im Inland, Bestellung aus dem Ausland, Versicherungen, Strom und Gas,
Gemeindesätze als Eingaben) liefert `abgaben` die **Liste** der Abgaben, die das Modell für sie kennt, jeweils
mit Betrag in Cent oder mit dem Grund, warum es keinen Betrag nennt. Jede Abgabe ruft die Rechenfunktion ihres
Moduls auf und rechnet nichts doppelt oder neu. Der Wortlaut der Gesetze steht in den importierten Modulen; hier
steht nur, welche Funktion für welche Abgabe aufgerufen wird.

## Die 20 Abgaben der Liste (Name, Modul, Funktion, Zeile in `site/steuern.json`)

* `Name.lohnsteuerJahresrechnung`: `EStG.Lohnsteuer.rechne` (Zeile „Lohnsteuer“), nur Kalenderjahre 2026 und 2027 (Tarif,
  Absetzbeträge und Werte sind für diese Jahre angelegt). Das ist die Jahresrechnung der
  Arbeitnehmerveranlagung (Steuer des Jahres auf volle Euro gerundet), nicht die monatlich einbehaltene
  Lohnsteuer (darum der Name); eine Gutschrift (negative Steuer) zählt als null Cent (**Lesart**, `lohnsteuer_gutschrift_null`):
  Die Liste kennt keine negative Abgabe, eine Erstattung mindert die Summe nicht.
* `Name.umsatzsteuer`: `UStG.Steuersatz.steuerAusBrutto` (Einkäufe im Inland, Brutto als Eingabe),
  `NEHG.Literpreis.ustCent` (Kraftstoff), Umsatzsteuer auf Strom und Gas (Zeile „Umsatzsteuer“).
* `Name.mineraloelsteuer`: `NEHG.Literpreis.moestCent`; `Name.co2Bepreisung`: `NEHG.Literpreis.co2Cent`.
* `Name.versicherungssteuer`: `VersStG.Steuersatz.Versicherung.steuer`; `Name.motorbezogeneVersicherungssteuer`:
  `VersStG.Motorbezogen.steuerMonat` und `inCent`.
* `Name.nova`: `NoVAG.Abgabe.ergebnis`; `Name.grundsteuer`: `GrStG.Steuer.grundsteuer`.
* `Name.hundeabgabe`: Wien `HAG.Hundeabgabe.hoechstbetrag` (Rahmen, Satz als Eingabe), andere Länder
  `GemeindeAbg.Hundeabgabe.abgabe`.
* `Name.wasserbezugsgebuehr`: `GemeindeAbg.Wasser.bezugsgebuehr`; `Name.abfallgebuehr`:
  `GemeindeAbg.Abfall.Gebuehr.summe` (beide mit dem Gemeindesatz als Eingabe).
* `Name.orfBeitrag`: `ORFBeitrG.Beitragspflicht.privatMonat`; `Name.ortstaxe`: Wien
  `TourismusAbg.Naechtigungsabgabe.wienOrtstaxe`, andere Länder `TourismusAbg.Naechtigungsabgabe.summe`.
* `Name.zoll`: `Einfuhr.Zoll.zoll`; `Name.einfuhrumsatzsteuer`: `Einfuhr.Einfuhrabgaben.eust`.
* `Name.parkabgabe`: Wien `WrParkG.Parkometer.abgabeCent`, andere Länder `GemeindeAbg.Parkabgabe.abgabe`.
* `Name.vignette`: `BStMG.Vignette.preis` (Preise nach § 12 Abs 6 BStMG, nach dem Tag des Erwerbs).
* `Name.reisedokumentgebuehr`: `GebG.Reisedokumente.gebuehrCent` (Zeile „Stempelgebühren …“).
* `Name.elektrizitaetsabgabe`: `ElAbgG.Abgabe.abgabe`; `Name.erdgasabgabe`: `ErdgasAbgG.Abgabe.abgabe`.

`zeile` nennt je Abgabe und Land die Zeile von `site/steuern.json`, in der die Abgabe steht (`none`, wo die Seite
für das Land keine Zeile hat).

Quelle der Normen: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0, Fassung vom 7. Dezember 2026. Die
Dokumentnummern stehen in den Dateiköpfen der importierten Module.

## Rechtsprechung

Keine eigene. Das Modul wendet Rechenfunktionen an, die Rechtsprechung steht in den importierten Modulen. Zum
Zusammenspiel der Abgaben (Umsatzsteuer auf Mineralölsteuer und CO2-Kosten) siehe `NEHG.Literpreis`; für „welche
Abgaben treffen mich?“ als Frage gibt es keine Entscheidung.

## Befunde

* **Nichts aus einem Satz, der nicht gelesen ist (`vignette_ab_dezember_2026`, `lohnsteuer_andere_jahre`,
  `hund_vorarlberg`, `nova_vor_2022`, `zoll_ohne_rechtslage`, `co2_nur_modellierte_ware`):** Wo das RIS (7. 12. 2026) keinen Satz
  hergibt, steht in der Liste `Betrag.nichtBerechenbar`, nie eine Null und nie ein hochgerechneter Wert: bei einer Vignette
  ohne Preisgrundlage (erster Gültigkeitstag vor dem 1. 12. 2025, Erwerb ab 2028 und einige Fälle 2027;
  `vignette_preisgrundlage_grenzen`), bei der Lohnsteuer für ein Kalenderjahr außer 2026 und 2027, bei der
  Hundeabgabe in Vorarlberg (kein Landesgesetz gefunden; für Salzburg das Modul ebenso, `GemeindeAbg.Hundeabgabe`), bei der
  NoVA für ein Kalenderjahr vor 2022, beim Zoll und der Einfuhrumsatzsteuer einer Einfuhr ab Juli 2028 (die Rechtslage nach der
  Pauschale ist im Modul `Einfuhr.Zoll` nur eine Annahme) und bei CO2-Kosten für Waren, die `NEHG.Literpreis` nicht kennt.
  „Nicht gefunden“ heißt nicht „gibt es nicht“. Wo ein Modul einen Fall nicht modelliert, steht ebenso `nichtBerechenbar`, nicht
  null: die Befreiungen der Wiener Hundeabgabe und Ortstaxe und der Wiener Parkometerabgabe (`hund_wien_befreiung`).
* **Eine Summe ist nur vollständig, wenn jeder Posten berechenbar ist (`summeBetrag_cent_iff`):** Ein einziger
  Posten ohne Betrag macht die Summe der Liste zu „nicht berechenbar“; die Summe der berechenbaren Posten
  (`summeBekannt`) ist dann eine untere Schranke, kein Gesamtergebnis.
* **Ohne Pkw keine Kfz-Abgaben (`ohne_pkw_keine_kfz_abgaben`, Modellfolge):** Hat die Lebenslage keinen Pkw, steht keine der
  Abgaben Mineralölsteuer, CO2-Bepreisung, motorbezogene Versicherungssteuer, NoVA, Parkabgabe und Vignette in
  der Liste (im Modell hängen Tankfüllungen, Parken und Vignette am Pkw). Das heißt nicht, dass ein Haushalt ohne Pkw nie
  Mineralölsteuer oder CO2-Kosten trägt (Heizöl, Flüssiggas, Treibstoff im Preis anderer Waren sind nicht modelliert).
* **Der Mieter hat im Modell nie eine vollständige Liste (`mieter_nie_vollstaendig`):** Die Grundsteuer steht in seiner
  Liste, ihr Betrag ist mangels Einheitswert und Hebesatz des Hauses `nichtBerechenbar`. Das ist eine Folge des Aufbaus der
  Lebenslage (Modellfolge), keine Aussage, dass ein Mieter keine Grundsteuer zahlt.
* **Die Lesart bestimmt, was „treffen mich“ zählt (`lesart_nur_laufende_le`, `lesart_geschuldete_le`):** Die
  Summe nur der laufenden Abgaben und die der vom Haushalt selbst geschuldeten sind nie höher als die Summe aller
  Posten der Liste; welche Summe gemeint ist, sagt das Gesetz nicht, es ist eine Lesart (Dateikopf, Annahme 3).
* **Umsatzsteuer auf Steuern (`ust_auf_abgaben_enthalten`):** Beim Tanken ist die Umsatzsteuer der Liste nie
  kleiner als die Umsatzsteuer auf den Produktpreis plus die Umsatzsteuer auf Mineralölsteuer und CO2-Kosten
  (jeweils für sich abgerundet), weil das Entgelt die beiden Abgaben mitumfasst (§ 4 Abs 1 UStG, `NEHG.Literpreis`).
  Im Beispiel von `Faelle.Abgabenjahr` trägt die Füllung damit Abgaben auf Abgaben.

## Annahmen

**Annahme 1 (Eingaben):** Alle Beträge sind Cent; Preise, Entgelte, Verbrauch, Einheitswert, Hebesatz und die
Sätze der Gemeinden (Hundeabgabe, Wasser, Abfall, Parken) sind Eingaben der Lebenslage. Fehlt eine Eingabe, steht
in der Liste `Grund.eingabeFehlt`, nicht null. Kalenderjahr der Lebenslage (`jahr`): bestimmt den Tarif der
Lohnsteuer, die Fassung der Wiener Hundeabgabe (bis und ab 1. 1. 2027), die NoVA-Werte und den Rahmen der
Parkabgaben. **Die übrigen Vorgänge tragen ihr eigenes Datum** (Tankfüllung, Strom, Gas, Urlaub, Bestellung, Vignette)
und der Satz richtet sich nach diesem Datum, nicht nach `jahr`; die Liste prüft nicht, dass es im Kalenderjahr der Lebenslage
liegt. Wer die Lebenslage auf ein anderes Jahr umstellt, muss die Daten dieser Vorgänge mitnehmen (`Faelle.Abgabenjahr.familie2027`).
Die Altwerte der NoVA (§ 6 Abs 7 letzter Satz NoVAG: Vertrag vor dem 1. Dezember, Lieferung vor dem 1. April des
Folgejahres) sind nicht vorgesehen: Die NoVA wird mit den Werten von `jahr` gerechnet. Voreinstellungen mit `true` hat die Lebenslage nicht; auch die
Verordnung nach § 5aa Preisgesetz ist je Tankfüllung eine Eingabe (`NEHG.Literpreis.Tankfuellung.preisgesetzVerordnung`).

**Annahme 2 (Überwälzung):** `Schuldner.imPreisUeberwaelzt` heißt: Gesetzlich schuldet ein anderer die Abgabe (der
Unternehmer die Umsatzsteuer, der Händler die NoVA, der Steuerlagerinhaber die Mineralölsteuer, der Lieferer die
Energieabgaben, der Eigentümer die Grundsteuer und die Gemeindegebühren), und der Haushalt trägt sie im Preis oder in
den Betriebskosten. Das ist eine Modellannahme: Das Gesetz schreibt die Überwälzung für Mineralölsteuer und
CO2-Kosten nicht vor (`NEHG.Literpreis`, Annahme 1), und ob die Grundsteuer und die Gemeindegebühren auf Mieter
überwälzt werden, hängt vom Vertrag und vom Anwendungsbereich des § 21 MRG ab (`GrStG.Steuer.abwaelzung`). Das Modell
führt die Grundsteuer, die Wassergebühr und die Abfallgebühr eines Mieters als überwälzt, ohne den
Anwendungsbereich des MRG zu prüfen (Lesart).

**Annahme 3 (Lesarten von „treffen mich“):** `Lesart` unterscheidet, welche Posten die Summe zählt: alle Posten der
Liste (`Lesart.alle`), nur die vom Haushalt selbst geschuldeten (`Lesart.nurGeschuldete`), nur die laufenden, also
nicht an einzelne Vorgänge geknüpften (`Lesart.nurLaufende`), und beides (`Lesart.laufendeGeschuldete`). Das sind
Lesarten des Begriffs, keine Rechtsfragen, und dazu gibt es keine Rechtsprechung.

**Annahme 4 (Tarife und Wohnort):** Wohnsitz und Gemeinde liegen im Land `land`; die Gemeinde setzt die Sätze fest
(Eingabe). Beim Urlaub gilt das Land des Urlaubsorts (`Urlaub.land`), nicht das des Wohnsitzes.

**Annahme 5 (Haftpflichtprämie):** Die Prämie der Kfz-Haftpflichtversicherung (`Kfz.haftpflichtpraemieCent`) ist
ohne die motorbezogene Versicherungssteuer gerechnet; die Versicherungssteuer von 11 Prozent kommt aus
`VersStG.Steuersatz` (wie in `Faelle.Pkwjahr`). Die Lesart der Versicherungssteuer (`VersStG.Steuersatz.Lesart`)
ist `Lesart.beide` (Hauptlesart), sie wirkt hier nur bei Kapitalversicherungen.

## Nicht modelliert

Siehe `nichtModelliert` (Zeilen von `site/steuern.json` ohne Modul, die einen Haushalt treffen können) und
`nichtInListe` (Zeilen mit Modul, die die Liste nicht aufruft, mit Grund). Außerdem: Befreiungen auf Antrag (etwa
vom ORF-Beitrag), Zeiträume ohne Haftpflichtversicherung (dann Kraftfahrzeugsteuer, `KfzStG`), Zahlungsfristen,
Säumniszuschläge, Strafen, Rundung der Gesamtsumme, Abgaben der Arbeitgeberseite, Umsatzsteuer auf den Fahrzeugkauf
(als Einkauf mit Brutto einzugeben), Verbrauchsteuern auf Tabak und Alkohol (`TabStG`, `AlkStG`) und Abgaben auf
Kapitalerträge. Mineralölsteuer und CO2-Kosten für Heizöl und Flüssiggas, für Heizen mit Erdgas (CO2-Bepreisung) und
für Treibstoff, der im Preis anderer Waren steckt; Fahrten ohne eigenen Pkw (Mietwagen, Carsharing).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Welche Abgaben treffen mich? Liste der 20 Abgaben einer Lebenslage (Lohnsteuer als Jahresrechnung, Umsatzsteuer, Mineralölsteuer, CO2-Bepreisung, Versicherungssteuer, NoVA, Hunde-, Wasser-, Abfall-, Park-, Orts- und Elektrizitätsabgabe, ORF-Beitrag u. a.) mit Betrag in Cent oder `nichtBerechenbar` samt Grund; Lesarten (alle, nur Geschuldete, nur laufende), untere Schranke der Summe; Modellfolge, keine Rechtsaussage | `summeBetrag_cent_iff`, `mieter_nie_vollstaendig`, `ohne_pkw_keine_kfz_abgaben`, `lesart_nur_laufende_le`, `lohnsteuer_gutschrift_null`, `nova_vor_2022`, `co2_nur_modellierte_ware`

namespace AustrianLawLean.Abgaben.Lebenslage

open Grundlagen

/-- Das Land (wie beim Wohnbauförderungsbeitrag, `WFBG.Wohnbaufoerderungsbeitrag.Land`, das die Module der
    Gemeindeabgaben verwenden). -/
abbrev Land := WFBG.Wohnbaufoerderungsbeitrag.Land

/-- Das Bundesland der Grundlagen als Land der Gemeindeabgaben-Module (dieselben neun Länder). -/
def landVon : Bundesland → Land
  | .burgenland => .burgenland
  | .kaernten => .kaernten
  | .niederoesterreich => .niederoesterreich
  | .oberoesterreich => .oberoesterreich
  | .salzburg => .salzburg
  | .steiermark => .steiermark
  | .tirol => .tirol
  | .vorarlberg => .vorarlberg
  | .wien => .wien

/-! ## Betrag, Abgabe, Name -/

/-- Warum die Liste keinen Betrag nennt. -/
inductive Grund where
  /-- Eine Eingabe der Lebenslage fehlt oder ist unbrauchbar (Gemeindesatz, Verbrauch, Hebesatz, Einheitswert,
      Zeiteinheit des Tarifs null). -/
  | eingabeFehlt
  /-- Der Satz oder Preis ist im RIS (Stand 7. 12. 2026) für diesen Zeitraum nicht gelesen oder nicht kundgemacht. -/
  | satzNichtGelesen
  /-- Der eingegebene Satz der Gemeinde liegt außerhalb des gesetzlichen Rahmens. -/
  | satzUnzulaessig
  /-- Für das Land wurde kein Landesgesetz gefunden (nicht gefunden, nicht „gibt es nicht“). -/
  | keinLandesgesetzGefunden
  /-- Das Landesgesetz regelt diesen Fall nicht, es gilt allein die Ermächtigung des FAG 2024. -/
  | landesgesetzRegeltNicht
  /-- Der Steuermessbetrag liegt unter 15 Cent und wird nicht festgestellt (`GrStG.Steuer.grundsteuer`). -/
  | nichtFestgestellt
  /-- Das Modul nennt für diesen Fall keinen Betrag. -/
  | modulOhneBetrag
  deriving DecidableEq, Repr

/-- Der Betrag einer Abgabe in der Liste: Cent oder der Grund, warum es keinen gibt. Ein nicht berechenbarer
    Betrag ist nicht null. -/
inductive Betrag where
  /-- Betrag in Cent. -/
  | cent (n : Nat)
  /-- Nicht berechenbar, mit dem Grund. -/
  | nichtBerechenbar (grund : Grund)
  deriving DecidableEq, Repr

/-- Summe zweier Beträge: nur berechenbar, wenn beide es sind; sonst der erste Grund. -/
def Betrag.plus : Betrag → Betrag → Betrag
  | .cent a, .cent b => .cent (a + b)
  | .nichtBerechenbar g, _ => .nichtBerechenbar g
  | .cent _, .nichtBerechenbar g => .nichtBerechenbar g

/-- Summe mehrerer Beträge (die leere Summe ist null Cent). -/
def summeBetrag (bs : List Betrag) : Betrag := bs.foldl Betrag.plus (.cent 0)

/-- Die Abgaben der Liste. -/
inductive Name where
  /-- Die Steuer des Jahres aus nichtselbständiger Arbeit nach der Jahresrechnung der Arbeitnehmerveranlagung
      (`EStG.Lohnsteuer.rechne`), **nicht** die vom Arbeitgeber monatlich einbehaltene Lohnsteuer: Die beiden fallen
      auseinander, wenn der Lohnzettel mehr oder weniger einbehielt, als die Jahresrechnung ergibt. -/
  | lohnsteuerJahresrechnung
  | umsatzsteuer
  | mineraloelsteuer
  | co2Bepreisung
  | versicherungssteuer
  | motorbezogeneVersicherungssteuer
  | nova
  | grundsteuer
  | hundeabgabe
  | wasserbezugsgebuehr
  | abfallgebuehr
  | orfBeitrag
  | ortstaxe
  | zoll
  | einfuhrumsatzsteuer
  | parkabgabe
  | vignette
  | reisedokumentgebuehr
  | elektrizitaetsabgabe
  | erdgasabgabe
  deriving DecidableEq, Repr

/-- Alle Namen, in der Reihenfolge der Liste. -/
def Name.alle : List Name :=
  [.lohnsteuerJahresrechnung, .umsatzsteuer, .mineraloelsteuer, .co2Bepreisung, .versicherungssteuer,
   .motorbezogeneVersicherungssteuer, .nova, .grundsteuer, .hundeabgabe, .wasserbezugsgebuehr, .abfallgebuehr,
   .orfBeitrag, .ortstaxe, .zoll, .einfuhrumsatzsteuer, .parkabgabe, .vignette, .reisedokumentgebuehr,
   .elektrizitaetsabgabe, .erdgasabgabe]

/-- Jeder Name steht in `Name.alle`. -/
theorem mem_alle (n : Name) : n ∈ Name.alle := by
  cases n <;> simp [Name.alle]

/-- Die Norm, auf der die Abgabe beruht (Gesetz und Paragraph; die Länderabgaben je nach Land im Landesrecht,
    siehe das Modul). -/
def Name.norm : Name → String
  | .lohnsteuerJahresrechnung => "EStG 1988 §§ 2, 16, 18, 33, 34, 39, 41"
  | .umsatzsteuer => "UStG 1994 §§ 4, 10"
  | .mineraloelsteuer => "MinStG 2022 § 3"
  | .co2Bepreisung => "NEHG 2022 §§ 3, 10, 19, Anlage 1"
  | .versicherungssteuer => "VersStG 1953 § 5"
  | .motorbezogeneVersicherungssteuer => "VersStG 1953 § 6"
  | .nova => "NoVAG 1991 §§ 1 bis 6"
  | .grundsteuer => "GrStG 1955 §§ 9, 18, 19"
  | .hundeabgabe => "Hundeabgabegesetze (Wien: HAG §§ 2, 3; sonst Landesrecht, Gemeindeabgabe nach FAG 2024)"
  | .wasserbezugsgebuehr => "Wassergebühren nach Landesrecht und Gemeinderecht"
  | .abfallgebuehr => "Abfallgebühren nach Landesrecht und Gemeinderecht"
  | .orfBeitrag => "ORF-Beitrags-Gesetz 2024 §§ 2, 3, 4, 7; ORF-G § 31 Abs 19"
  | .ortstaxe => "Nächtigungsabgaben nach Landesrecht (je Land)"
  | .zoll => "ZollR-DG §§ 2 Abs 4, 86, 87; Unionsrecht (Pauschalzoll)"
  | .einfuhrumsatzsteuer => "UStG 1994 §§ 1 Abs 1 Z 3, 5, 10, 12 Abs 1 Z 2"
  | .parkabgabe => "Parkgebührengesetze der Länder, Wiener Parkometergesetz 2006"
  | .vignette => "BStMG 2002 § 12"
  | .reisedokumentgebuehr => "GebG 1957 § 14 Tarifpost 9"
  | .elektrizitaetsabgabe => "ElAbgG §§ 1 bis 5, 7"
  | .erdgasabgabe => "ErdgasAbgG §§ 1 bis 6, 8"

/-- Wie oft die Abgabe anfällt. -/
inductive Rhythmus where
  /-- Laufend: jedes Jahr, aus Einkommen, Eigentum, Haltung oder Vertrag, unabhängig von einzelnen Vorgängen. -/
  | laufend
  /-- An einen einzelnen Vorgang geknüpft: Kauf, Fahrt, Reise, Bestellung, Behördenweg. -/
  | beiVorgang
  deriving DecidableEq, Repr

/-- Der Rhythmus je Abgabe. -/
def Name.rhythmus : Name → Rhythmus
  | .lohnsteuerJahresrechnung => .laufend
  | .umsatzsteuer => .beiVorgang
  | .mineraloelsteuer => .beiVorgang
  | .co2Bepreisung => .beiVorgang
  | .versicherungssteuer => .laufend
  | .motorbezogeneVersicherungssteuer => .laufend
  | .nova => .beiVorgang
  | .grundsteuer => .laufend
  | .hundeabgabe => .laufend
  | .wasserbezugsgebuehr => .laufend
  | .abfallgebuehr => .laufend
  | .orfBeitrag => .laufend
  | .ortstaxe => .beiVorgang
  | .zoll => .beiVorgang
  | .einfuhrumsatzsteuer => .beiVorgang
  | .parkabgabe => .beiVorgang
  | .vignette => .beiVorgang
  | .reisedokumentgebuehr => .beiVorgang
  | .elektrizitaetsabgabe => .laufend
  | .erdgasabgabe => .laufend

/-- Wer die Abgabe trägt (Modellannahme, siehe Dateikopf, Annahme 2). -/
inductive Schuldner where
  /-- Der Haushalt schuldet die Abgabe selbst. -/
  | haushalt
  /-- Gesetzlich schuldet ein anderer, der Haushalt trägt sie im Preis oder in den Betriebskosten. -/
  | imPreisUeberwaelzt
  deriving DecidableEq, Repr

/-- Ein Posten der Liste: die Abgabe, ihr Betrag und wer sie trägt. -/
structure Abgabe where
  /-- Die Abgabe. -/
  name : Name
  /-- Betrag in Cent oder der Grund, warum es keinen gibt. -/
  betrag : Betrag
  /-- Wer sie trägt. -/
  schuldner : Schuldner
  deriving DecidableEq, Repr

/-! ## Die Lebenslage -/

/-- Die Wohnform. -/
structure Grundstueck where
  /-- Grundstücksart für die Steuermesszahl (§ 19 GrStG). -/
  art : GrStG.Steuer.Grundstuecksart
  /-- Einheitswert in Cent. -/
  einheitswertCent : Nat
  /-- Hebesatz der Gemeinde in Prozent (Eingabe, `none`: nicht bekannt). -/
  hebesatzProzent : Option Nat

/-- Mieter oder Eigentümer. -/
inductive Wohnen where
  /-- Miete: Grundsteuer und Gemeindegebühren kommen über die Betriebskosten. -/
  | miete
  /-- Eigentum an Haus oder Wohnung. -/
  | eigentum (g : Grundstueck)

/-- Ein Hund des Haushalts. -/
structure Hund where
  /-- Art, Nummer des Hundes und Befreiungsgrund (`GemeindeAbg.Hundeabgabe.Hund`). -/
  hund : GemeindeAbg.Hundeabgabe.Hund
  /-- Alter in Monaten (nur Wien: abgabepflichtig über drei Monate, `HAG.Hundeabgabe.hundAbgabepflichtig`). -/
  alterMonate : Nat
  /-- Hundeführscheinpflichtig (nur Wien, ab 2027 doppelter Höchstbetrag). -/
  fuehrscheinpflichtig : Bool

/-- Der Kauf eines Neuwagens im Jahr der Lebenslage (NoVA). -/
structure Kauf where
  /-- Fahrzeug (Klasse, CO2, Leistung, Bemessungsgrundlage). -/
  fahrzeug : NoVAG.Tarif.Fahrzeug
  /-- Sachverhalt; das Jahr des Vorgangs setzt die Lebenslage (`Lebenslage.jahr`). -/
  sachverhalt : NoVAG.Abgabe.Sachverhalt

/-- Parken in einer Kurzparkzone (oder außerhalb) im Jahr. -/
structure Parken where
  /-- Ort (außer Wien). -/
  ort : GemeindeAbg.Parkabgabe.Ort
  /-- Fahrzeugangaben für die Befreiungen (außer Wien). -/
  fahrzeug : GemeindeAbg.Parkabgabe.Fahrzeug
  /-- Satz der Gemeinde je Einheit in Cent (Eingabe, `none`: nicht bekannt). -/
  satzCent : Option Nat
  /-- Gesamte Parkdauer im Jahr in Minuten (die Einheiten werden je Vorgang gerundet, hier ein einziger Vorgang). -/
  minuten : Nat
  /-- Zeiteinheit des Tarifs in Minuten (nur Wien, `WrParkG.Parkometer.Tarif.einheitMinuten`, Eingabe). -/
  tarifEinheitMinuten : Nat

/-- Ein Pkw des Haushalts mit allem, was an ihm hängt. -/
structure Kfz where
  /-- Berechnungsart und Eckdaten für die motorbezogene Versicherungssteuer. -/
  motor : VersStG.Motorbezogen.Pkw
  /-- Ausnahmen von der motorbezogenen Versicherungssteuer. -/
  ausnahmen : VersStG.Motorbezogen.Ausnahmen := {}
  /-- Zahlweise der Versicherungsprämie. -/
  zahlweise : VersStG.Motorbezogen.Zahlweise
  /-- Monate des Jahres, in denen die Haftpflichtversicherung besteht (höchstens 12 zählen). -/
  versicherungsmonate : Nat
  /-- Jahresprämie der Haftpflichtversicherung in Cent, ohne motorbezogene Versicherungssteuer. -/
  haftpflichtpraemieCent : Nat
  /-- Kauf als Neuwagen im Jahr (NoVA), `none`: kein Kauf. -/
  kauf : Option Kauf := none
  /-- Tankfüllungen des Jahres. -/
  tankfuellungen : List NEHG.Literpreis.Tankfuellung := []
  /-- Parken in Kurzparkzonen. -/
  parken : Option Parken := none
  /-- Gekaufte Vignette für Autobahnen und Schnellstraßen (mehrspurig, Pkw) mit dem Tag des Erwerbs, von dem der Preis
      abhängt (§ 12 Abs 6 BStMG). -/
  vignette : Option (BStMG.Vignette.Vignette × Datum) := none

/-- Stromverbrauch des Jahres mit Preis (Elektrizitätsabgabe und Umsatzsteuer). -/
structure Strom where
  /-- Verbrauch in kWh. -/
  kwh : Nat
  /-- Zeitpunkt der Lieferung (Jahr, Monat; für den Satz). -/
  zeitpunkt : Energieabgaben.Gemeinsam.Zeitpunkt
  /-- Voraussetzungen für den Haushaltssatz (natürliche Person, zahlungspflichtig, Haushalts-Lastprofil). -/
  abnehmer : ElAbgG.Abgabe.Abnehmer
  /-- Preis ohne Energieabgabe und Umsatzsteuer in Cent. -/
  preisCent : Nat

/-- Gasverbrauch des Jahres mit Preis (Erdgasabgabe und Umsatzsteuer). -/
structure Gas where
  /-- Verbrauch in Kubikmetern (die Abgabe knüpft an Kubikmeter an). -/
  kubikmeter : Nat
  /-- Zeitpunkt der Lieferung (Jahr, Monat; für den Satz). -/
  zeitpunkt : Energieabgaben.Gemeinsam.Zeitpunkt
  /-- Preis ohne Energieabgabe und Umsatzsteuer in Cent. -/
  preisCent : Nat

/-- Ein Urlaub im Inland. -/
structure Urlaub where
  /-- Land des Urlaubsorts. -/
  land : Land
  /-- Monat der Nächtigung als JJJJMM (für die Fassung des Satzes). -/
  monat : Nat
  /-- Tag der Nächtigung (für die Altersgrenze). -/
  tag : Datum
  /-- Anzahl der Nächte je Person. -/
  naechte : Nat
  /-- Kategorie der Unterkunft. -/
  kategorie : TourismusAbg.Naechtigungsabgabe.Kategorie
  /-- Maßgeblicher Satz: der Betrag im Gesetz oder der geltende Wert. -/
  quelle : TourismusAbg.Naechtigungsabgabe.Quelle
  /-- Satz der Gemeinde, des Tourismusverbandes oder der Verordnung in Cent (Eingabe, `none`: nicht bekannt). -/
  satzCent : Option Nat
  /-- Die Gäste. -/
  gaeste : List TourismusAbg.Naechtigungsabgabe.Gast
  /-- Nur Wien: Entgelt der Unterkunft ohne Umsatzsteuer in Cent (Prozent des Entgelts). -/
  entgeltCent : Nat

/-- Eine Bestellung aus dem Ausland (Drittland). -/
structure Bestellung where
  /-- Sendung für den Zoll. -/
  sendung : Einfuhr.Zoll.Sendung
  /-- Zuschläge für die Einfuhrumsatzsteuer und ihr Satz. -/
  zuschlaege : Einfuhr.Einfuhrabgaben.Zuschlaege
  /-- Jahr der Einfuhr. -/
  jahr : Nat
  /-- Monat der Einfuhr (1 bis 12). -/
  monat : Nat
  /-- Die Einfuhrumsatzsteuer ist befreit (Eingabe, nicht geprüft). -/
  eustBefreit : Bool

/-- Die Lebenslage eines Haushalts im Kalenderjahr `jahr`. Alle Beträge in Cent. -/
structure Lebenslage where
  /-- Kalenderjahr. -/
  jahr : Nat
  /-- Bundesland des Wohnsitzes (die Gemeinde setzt die Sätze fest). -/
  land : Bundesland
  /-- Miete oder Eigentum. -/
  wohnen : Wohnen
  /-- Die im Zentralen Melderegister an der Adresse mit Hauptwohnsitz erfassten Personen (ORF-Beitrag). -/
  personen : List ORFBeitrG.Beitragspflicht.Person
  /-- Zahl der Monate des Jahres mit dem Hauptwohnsitz an der Adresse. -/
  orfMonate : Nat
  /-- Einkommen aus nichtselbständiger Arbeit (Lohnsteuer und Veranlagung), `none`: keines. -/
  lohn : Option EStG.Lohnsteuer.Jahresfall := none
  /-- Einkäufe im Inland mit Steuersatz und Bruttopreis in Cent (ohne Kraftstoff, Strom und Gas). -/
  einkaeufe : List (UStG.Steuersatz.Satz × Nat) := []
  /-- Versicherungen mit Entgelt in Cent (ohne die Kfz-Haftpflicht, die im Pkw steht). -/
  versicherungen : List (VersStG.Steuersatz.Versicherung × Nat) := []
  /-- Hunde. -/
  hunde : List Hund := []
  /-- Satz der Gemeinde je Hund und Jahr in Cent (Eingabe). -/
  hundesatzCent : Option Nat := none
  /-- Nutzhundesatz der Gemeinde in Cent (nur Niederösterreich braucht ihn). -/
  nutzhundesatzCent : Option Nat := none
  /-- Wasserverbrauch in Kubikmetern (Eingabe). -/
  wasserKubikmeter : Option Nat := none
  /-- Wasserbezugsgebühr der Gemeinde je Kubikmeter in Cent (Eingabe). -/
  wassergebuehrJeM3Cent : Option Nat := none
  /-- Abfallgebühr: Grundgebühr und mengenabhängiger Teil in Cent (Eingabe). -/
  abfall : Option GemeindeAbg.Abfall.Gebuehr := none
  /-- Strom. -/
  strom : Option Strom := none
  /-- Gas. -/
  gas : Option Gas := none
  /-- Pkw. -/
  pkw : Option Kfz := none
  /-- Urlaub im Inland. -/
  urlaub : Option Urlaub := none
  /-- Bestellungen aus dem Ausland. -/
  bestellungen : List Bestellung := []
  /-- Reisedokumente, die der Haushalt beantragt. -/
  reisedokumente : List GebG.Reisedokumente.Dokument := []

/-! ## Die Beträge, Abgabe für Abgabe -/

/-- Die Lohnsteuer der Jahresrechnung (nur 2026 und 2027), eine Gutschrift gilt hier als keine Abgabe (0). -/
def lohnsteuerBetrag (l : Lebenslage) : Betrag :=
  match l.lohn with
  | none => .nichtBerechenbar .eingabeFehlt
  | some f =>
    if l.jahr = 2026 then
      .cent (EStG.Lohnsteuer.rechne EStG.Tarif.tarif2026 EStG.Absetzbetraege.betraege2026
        EStG.Sonderzahlungen.werte2026 f).steuer.toNat
    else if l.jahr = 2027 then
      .cent (EStG.Lohnsteuer.rechne EStG.Tarif.tarif2027 EStG.Absetzbetraege.betraege2027
        EStG.Sonderzahlungen.werte2027 f).steuer.toNat
    else .nichtBerechenbar .satzNichtGelesen

/-- Die Ware einer Tankfüllung, für die `NEHG.Literpreis` Mineralölsteuer und CO2-Kosten rechnet: Benzin und Gasöl (die
    Liste kennt Tankfüllungen von Pkw; für andere Waren, etwa Flüssiggas in Kilogramm oder Heizöl, nennt sie keinen Betrag). -/
def tankwareModelliert (w : MinStG.Steuersaetze.Ware) : Bool :=
  match w with
  | .benzinZ1 => true
  | .benzinZ2 => true
  | .gasoel => true
  | _ => false

/-- Der Haushalt tankt (Pkw mit mindestens einer Tankfüllung). -/
def tankt (l : Lebenslage) : Bool :=
  match l.pkw with
  | none => false
  | some p => !p.tankfuellungen.isEmpty

/-- Die Elektrizitätsabgabe in Cent (kaufmännisch gerundet aus Millicent); `none`, wenn für den Zeitpunkt kein
    Satz gelesen ist. -/
def stromAbgabeCent (s : Strom) : Option Nat :=
  (ElAbgG.Abgabe.satz s.zeitpunkt .lieferung s.abnehmer.skzgVoraussetzung).map fun sz =>
    Energieabgaben.Gemeinsam.inCentGerundet (ElAbgG.Abgabe.abgabe s.kwh sz)

/-- Die Erdgasabgabe in Cent (kaufmännisch gerundet aus Millicent); `none`, wenn für den Zeitpunkt kein Satz
    gelesen ist. -/
def gasAbgabeCent (g : Gas) : Option Nat :=
  (ErdgasAbgG.Abgabe.satz g.zeitpunkt .erdgas).map fun sz =>
    Energieabgaben.Gemeinsam.inCentGerundet (ErdgasAbgG.Abgabe.abgabe g.kubikmeter sz)

/-- Die Umsatzsteuer: im Bruttopreis der Einkäufe enthalten, beim Tanken auf Produktpreis, Mineralölsteuer und
    CO2-Kosten, bei Strom und Gas auf Preis und Energieabgabe. -/
def umsatzsteuerBetrag (l : Lebenslage) : Betrag :=
  summeBetrag
    (l.einkaeufe.map (fun e => Betrag.cent (UStG.Steuersatz.steuerAusBrutto e.1 e.2)) ++
     (match l.pkw with
      | none => []
      | some p =>
        p.tankfuellungen.map fun f =>
          if tankwareModelliert f.ware then Betrag.cent (NEHG.Literpreis.ustCent f)
          else Betrag.nichtBerechenbar .modulOhneBetrag) ++
     (match l.strom with
      | none => []
      | some s =>
        [match stromAbgabeCent s with
         | none => Betrag.nichtBerechenbar .satzNichtGelesen
         | some a => Betrag.cent (UStG.Steuersatz.steuer .normal (s.preisCent + a))]) ++
     (match l.gas with
      | none => []
      | some g =>
        [match gasAbgabeCent g with
         | none => Betrag.nichtBerechenbar .satzNichtGelesen
         | some a => Betrag.cent (UStG.Steuersatz.steuer .normal (g.preisCent + a))]))

/-- Die Mineralölsteuer aller Tankfüllungen. -/
def mineraloelsteuerBetrag (l : Lebenslage) : Betrag :=
  match l.pkw with
  | none => .cent 0
  | some p =>
    summeBetrag (p.tankfuellungen.map fun f =>
      if tankwareModelliert f.ware then Betrag.cent (NEHG.Literpreis.moestCent f)
      else Betrag.nichtBerechenbar .modulOhneBetrag)

/-- Die CO2-Kosten aller Tankfüllungen; in einem Monat ohne nationalen Handel (`NEHG.Preis.ausgabewert` ist
    `none`) nicht berechenbar (das Modell sagt dann nicht, ob andere Kosten anfallen), ebenso für eine Ware, die
    `tankwareModelliert` nicht kennt (`NEHG.Literpreis.co2Cent` gäbe dort null Cent, kein Betrag). -/
def co2Betrag (l : Lebenslage) : Betrag :=
  match l.pkw with
  | none => .cent 0
  | some p =>
    summeBetrag (p.tankfuellungen.map fun f =>
      if !tankwareModelliert f.ware then Betrag.nichtBerechenbar .modulOhneBetrag
      else if (NEHG.Preis.ausgabewert f.jahr f.monat).isSome then Betrag.cent (NEHG.Literpreis.co2Cent f)
      else Betrag.nichtBerechenbar .satzNichtGelesen)

/-- Die Versicherungssteuer auf alle Versicherungsentgelte, auch auf die Kfz-Haftpflicht (11 Prozent). -/
def versicherungssteuerBetrag (l : Lebenslage) : Betrag :=
  summeBetrag
    ((l.versicherungen.map fun e => Betrag.cent (VersStG.Steuersatz.Versicherung.steuer .beide e.1 e.2)) ++
     (match l.pkw with
      | none => []
      | some p => [Betrag.cent (VersStG.Steuersatz.Versicherung.steuer .beide .andere p.haftpflichtpraemieCent)]))

/-- Die motorbezogene Versicherungssteuer des Jahres in Cent: Monatssteuer mal Monate mit Versicherung (höchstens
    zwölf), kaufmännisch auf Cent gerundet (`VersStG.Motorbezogen.inCent`). -/
def motorbezogenBetrag (l : Lebenslage) : Betrag :=
  match l.pkw with
  | none => .cent 0
  | some p =>
    .cent (VersStG.Motorbezogen.inCent
      (min p.versicherungsmonate 12 * VersStG.Motorbezogen.steuerMonat p.ausnahmen p.motor p.zahlweise))

/-- Die NoVA beim Neuwagenkauf (bei Befreiung null, bei Befreiung im Wege der Vergütung zunächst der volle Betrag).
    Die Werte des Tarifs (`NoVAG.Tarif.abzugPkw`, `NoVAG.Tarif.malusgrenzePkw`) gelten für Jahre ab 2022; für ein früheres
    Kalenderjahr nennt die Liste keinen Betrag. -/
def novaBetrag (l : Lebenslage) : Betrag :=
  match l.pkw with
  | none => .cent 0
  | some p =>
    match p.kauf with
    | none => .cent 0
    | some k =>
      if l.jahr < 2022 then .nichtBerechenbar .satzNichtGelesen
      else
        match NoVAG.Abgabe.ergebnis l.jahr k.fahrzeug { k.sachverhalt with vorgangJahr := l.jahr } with
        | .steuerpflichtig c => .cent c
        | .befreit _ => .cent 0
        | .befreitImWegeDerVerguetung c => .cent c

/-- Die Grundsteuer: beim Eigentümer berechnet, beim Mieter fehlt der Einheitswert des Hauses (Eingabe fehlt). -/
def grundsteuerBetrag (l : Lebenslage) : Betrag :=
  match l.wohnen with
  | .miete => .nichtBerechenbar .eingabeFehlt
  | .eigentum g =>
    match g.hebesatzProzent with
    | none => .nichtBerechenbar .eingabeFehlt
    | some h =>
      match GrStG.Steuer.grundsteuer g.art g.einheitswertCent h with
      | none => .nichtBerechenbar .nichtFestgestellt
      | some c => .cent c

/-- Die Hundeabgabe eines Hundes: Wien (der Satz muss im Höchstbetrag liegen, Hunde bis drei Monate zahlen nichts; die
    Befreiungen des § 4 HAG sind nicht modelliert, ein angegebener Befreiungsgrund gibt keinen Betrag), sonst nach dem
    Landesgesetz (Befreiung null, Satz außerhalb des Rahmens und fehlende Landesgesetze als Grund). -/
def hundBetrag (l : Lebenslage) (h : Hund) : Betrag :=
  match l.hundesatzCent with
  | none => .nichtBerechenbar .eingabeFehlt
  | some satz =>
    match l.land with
    | .wien =>
      if h.hund.grund.isSome then .nichtBerechenbar .modulOhneBetrag
      else if HAG.Hundeabgabe.hundAbgabepflichtig h.alterMonate then
        if satz ≤ HAG.Hundeabgabe.hoechstbetrag (if l.jahr < 2027 then .bis2026 else .ab2027) h.hund.nr
            h.fuehrscheinpflichtig then .cent satz
        else .nichtBerechenbar .satzUnzulaessig
      else .cent 0
    | land =>
      match l.nutzhundesatzCent, land with
      | none, .niederoesterreich => .nichtBerechenbar .eingabeFehlt
      | nutz, _ =>
        match GemeindeAbg.Hundeabgabe.abgabe (landVon land) h.hund (nutz.getD 0) satz with
        | .betrag c => .cent c
        | .befreit _ => .cent 0
        | .satzUnzulaessig => .nichtBerechenbar .satzUnzulaessig
        | .nichtGeregelt => .nichtBerechenbar .landesgesetzRegeltNicht
        | .keinLandesgesetzGefunden => .nichtBerechenbar .keinLandesgesetzGefunden
        | .anderesModul => .nichtBerechenbar .modulOhneBetrag

/-- Die Hundeabgabe aller Hunde. -/
def hundeabgabeBetrag (l : Lebenslage) : Betrag := summeBetrag (l.hunde.map (hundBetrag l))

/-- Die Wasserbezugsgebühr: Verbrauch mal Gebühr je Kubikmeter. -/
def wasserBetrag (l : Lebenslage) : Betrag :=
  match l.wasserKubikmeter, l.wassergebuehrJeM3Cent with
  | some k, some g => .cent (GemeindeAbg.Wasser.bezugsgebuehr k g)
  | _, _ => .nichtBerechenbar .eingabeFehlt

/-- Die Abfallgebühr: Grundgebühr plus mengenabhängiger Teil. -/
def abfallBetrag (l : Lebenslage) : Betrag :=
  match l.abfall with
  | none => .nichtBerechenbar .eingabeFehlt
  | some g => .cent g.summe

/-- Der Haushalt ist ORF-beitragspflichtig: die Adresse ist beitragspflichtig und es gibt einen Schuldner. -/
def orfPflichtig (l : Lebenslage) : Bool :=
  ORFBeitrG.Beitragspflicht.adresseBeitragspflichtig { personen := l.personen } &&
    !(ORFBeitrG.Beitragspflicht.schuldner { personen := l.personen }).isEmpty

/-- Der ORF-Beitrag des Jahres: der Monatsbeitrag der Adresse mal Monate (einmal je Adresse, höchstens zwölf Monate). -/
def orfBetrag (l : Lebenslage) : Betrag :=
  .cent (ORFBeitrG.Beitragspflicht.privatMonat { personen := l.personen } * min l.orfMonate 12)

/-- Der Grund, aus dem die Ortstaxe außerhalb Wiens nicht berechenbar ist. -/
def ortstaxeGrund (u : Urlaub) : Grund :=
  match TourismusAbg.Naechtigungsabgabe.betragOhneBefreiung u.land u.monat u.kategorie u.quelle u.satzCent with
  | .wertUnbekannt => .satzNichtGelesen
  | .keinSatz => .satzNichtGelesen
  | .satzUnzulaessig => if u.satzCent.isNone then .eingabeFehlt else .satzUnzulaessig
  | _ => .modulOhneBetrag

/-- Die Ortstaxe des Urlaubs: Wien Prozent des Entgelts (die Befreiungen des § 11 Abs 3 Wiener Tourismusförderungsgesetz sind
    hier nicht modelliert: Gibt ein Gast einen Befreiungsgrund an, nennt die Liste keinen Betrag), sonst je Nächtigung und
    Person nach dem Land. -/
def ortstaxeBetrag (l : Lebenslage) : Betrag :=
  match l.urlaub with
  | none => .cent 0
  | some u =>
    match u.land with
    | .wien =>
      if u.gaeste.any (fun g => g.grund.isSome) then .nichtBerechenbar .modulOhneBetrag
      else .cent (TourismusAbg.Naechtigungsabgabe.wienOrtstaxe u.monat u.entgeltCent)
    | _ =>
      match TourismusAbg.Naechtigungsabgabe.summe u.land u.monat u.kategorie u.quelle u.satzCent u.tag u.naechte
          u.gaeste with
      | some c => .cent c
      | none => .nichtBerechenbar (ortstaxeGrund u)

/-- Die Rechtslage der Wertfreigrenze im Monat der Einfuhr, wenn sie gelesen ist: bis 30. Juni 2026 die Befreiung, danach
    die Pauschale bis zum 1. Juli 2028. Für Einfuhren danach (`Einfuhr.Zoll.Rechtslage.nachPauschale`, eine Annahme des
    Moduls, nicht gelesen) gibt es keine Rechtslage. -/
def bestellRechtslage (b : Bestellung) : Option Einfuhr.Zoll.Rechtslage :=
  match Einfuhr.Zoll.rechtslageAm (Einfuhr.Zoll.monat b.jahr b.monat) with
  | .nachPauschale => none
  | r => some r

/-- Der Zoll aller Bestellungen (für Einfuhren ab Juli 2028 nicht berechenbar, `bestellRechtslage`). -/
def zollBetrag (l : Lebenslage) : Betrag :=
  summeBetrag (l.bestellungen.map fun b =>
    match bestellRechtslage b with
    | none => Betrag.nichtBerechenbar .satzNichtGelesen
    | some r => Betrag.cent (Einfuhr.Zoll.zoll r b.sendung))

/-- Die Einfuhrumsatzsteuer aller Bestellungen (für Einfuhren ab Juli 2028 nicht berechenbar, `bestellRechtslage`). -/
def eustBetrag (l : Lebenslage) : Betrag :=
  summeBetrag (l.bestellungen.map fun b =>
    match bestellRechtslage b with
    | none => Betrag.nichtBerechenbar .satzNichtGelesen
    | some r => Betrag.cent (Einfuhr.Einfuhrabgaben.eust r b.sendung b.zuschlaege b.eustBefreit))

/-- Die Parkabgabe: Wien nach dem Tarif der Gemeinde (nur mehrspurige Fahrzeuge in Kurzparkzonen, § 1 Parkometergesetz 2006;
    die Befreiungen der Verordnung sind nicht modelliert; eine Zeiteinheit von null Minuten ist keine Eingabe), sonst nach dem
    Rahmen des Landes (der Rahmen ist für Jahre ab 2022 gelesen, `GemeindeAbg.Parkabgabe.rahmen`). -/
def parkenBetrag (l : Lebenslage) : Betrag :=
  match l.pkw with
  | none => .cent 0
  | some p =>
    match p.parken with
    | none => .cent 0
    | some pk =>
      match pk.satzCent with
      | none => .nichtBerechenbar .eingabeFehlt
      | some satz =>
        match l.land with
        | .wien =>
          if pk.fahrzeug.mehrspurig = false then .cent 0
          else if pk.ort = .ausserhalb then .nichtBerechenbar .landesgesetzRegeltNicht
          else if pk.fahrzeug.grund.isSome then .nichtBerechenbar .modulOhneBetrag
          else if pk.tarifEinheitMinuten = 0 then .nichtBerechenbar .eingabeFehlt
          else .cent (WrParkG.Parkometer.abgabeCent ⟨satz, pk.tarifEinheitMinuten⟩ pk.minuten)
        | land =>
          if l.jahr < 2022 then .nichtBerechenbar .satzNichtGelesen
          else
            match GemeindeAbg.Parkabgabe.abgabe (landVon land) l.jahr pk.ort pk.fahrzeug satz pk.minuten with
            | .betrag c => .cent c
            | .befreit _ => .cent 0
            | .nichtMehrspurig => .cent 0
            | .satzUnzulaessig => .nichtBerechenbar .satzUnzulaessig
            | .nichtGeregelt => .nichtBerechenbar .landesgesetzRegeltNicht
            | .anderesModul => .nichtBerechenbar .modulOhneBetrag

/-- Der Preis der Vignette für den Pkw (mehrspurig). -/
def vignetteBetrag (l : Lebenslage) : Betrag :=
  match l.pkw with
  | none => .cent 0
  | some p =>
    match p.vignette with
    | none => .cent 0
    | some (v, erworben) =>
      match BStMG.Vignette.preisgrundlage erworben v with
      | none => .nichtBerechenbar .satzNichtGelesen
      | some pr => .cent (BStMG.Vignette.preis pr .mehrspurig v.typ)

/-- Die Gebühren der Reisedokumente. -/
def reisedokumentBetrag (l : Lebenslage) : Betrag :=
  summeBetrag (l.reisedokumente.map fun d => Betrag.cent (GebG.Reisedokumente.gebuehrCent d))

/-- Die Elektrizitätsabgabe. -/
def elektrizitaetsabgabeBetrag (l : Lebenslage) : Betrag :=
  match l.strom with
  | none => .cent 0
  | some s =>
    match stromAbgabeCent s with
    | none => .nichtBerechenbar .satzNichtGelesen
    | some a => .cent a

/-- Die Erdgasabgabe. -/
def erdgasabgabeBetrag (l : Lebenslage) : Betrag :=
  match l.gas with
  | none => .cent 0
  | some g =>
    match gasAbgabeCent g with
    | none => .nichtBerechenbar .satzNichtGelesen
    | some a => .cent a

/-- Der Betrag je Abgabe. -/
def betrag : Name → Lebenslage → Betrag
  | .lohnsteuerJahresrechnung => lohnsteuerBetrag
  | .umsatzsteuer => umsatzsteuerBetrag
  | .mineraloelsteuer => mineraloelsteuerBetrag
  | .co2Bepreisung => co2Betrag
  | .versicherungssteuer => versicherungssteuerBetrag
  | .motorbezogeneVersicherungssteuer => motorbezogenBetrag
  | .nova => novaBetrag
  | .grundsteuer => grundsteuerBetrag
  | .hundeabgabe => hundeabgabeBetrag
  | .wasserbezugsgebuehr => wasserBetrag
  | .abfallgebuehr => abfallBetrag
  | .orfBeitrag => orfBetrag
  | .ortstaxe => ortstaxeBetrag
  | .zoll => zollBetrag
  | .einfuhrumsatzsteuer => eustBetrag
  | .parkabgabe => parkenBetrag
  | .vignette => vignetteBetrag
  | .reisedokumentgebuehr => reisedokumentBetrag
  | .elektrizitaetsabgabe => elektrizitaetsabgabeBetrag
  | .erdgasabgabe => erdgasabgabeBetrag

/-! ## Wann eine Abgabe in der Liste steht -/

/-- Die Bedingung, unter der die Abgabe in der Liste steht (Tabelle der Aufnahme). -/
def bedingung : Name → Lebenslage → Bool
  | .lohnsteuerJahresrechnung, l => l.lohn.isSome
  | .umsatzsteuer, l => !l.einkaeufe.isEmpty || tankt l || l.strom.isSome || l.gas.isSome
  | .mineraloelsteuer, l => tankt l
  | .co2Bepreisung, l => tankt l
  | .versicherungssteuer, l => !l.versicherungen.isEmpty || l.pkw.isSome
  | .motorbezogeneVersicherungssteuer, l => l.pkw.isSome
  | .nova, l => (l.pkw.bind (·.kauf)).isSome
  | .grundsteuer, _ => true
  | .hundeabgabe, l => !l.hunde.isEmpty
  | .wasserbezugsgebuehr, _ => true
  | .abfallgebuehr, _ => true
  | .orfBeitrag, l => orfPflichtig l
  | .ortstaxe, l => l.urlaub.isSome
  | .zoll, l => !l.bestellungen.isEmpty
  | .einfuhrumsatzsteuer, l => !l.bestellungen.isEmpty
  | .parkabgabe, l => (l.pkw.bind (·.parken)).isSome
  | .vignette, l => (l.pkw.bind (·.vignette)).isSome
  | .reisedokumentgebuehr, l => !l.reisedokumente.isEmpty
  | .elektrizitaetsabgabe, l => l.strom.isSome
  | .erdgasabgabe, l => l.gas.isSome

/-- Wer die Abgabe trägt: Grundsteuer, Wasser und Abfall beim Mieter überwälzt, Umsatzsteuer, Mineralölsteuer,
    CO2-Kosten, NoVA und Energieabgaben immer im Preis (Annahme 2), alles andere schuldet der Haushalt. -/
def schuldnerVon : Name → Lebenslage → Schuldner
  | .umsatzsteuer, _ => .imPreisUeberwaelzt
  | .mineraloelsteuer, _ => .imPreisUeberwaelzt
  | .co2Bepreisung, _ => .imPreisUeberwaelzt
  | .nova, _ => .imPreisUeberwaelzt
  | .elektrizitaetsabgabe, _ => .imPreisUeberwaelzt
  | .erdgasabgabe, _ => .imPreisUeberwaelzt
  | .grundsteuer, l => match l.wohnen with | .miete => .imPreisUeberwaelzt | .eigentum _ => .haushalt
  | .wasserbezugsgebuehr, l => match l.wohnen with | .miete => .imPreisUeberwaelzt | .eigentum _ => .haushalt
  | .abfallgebuehr, l => match l.wohnen with | .miete => .imPreisUeberwaelzt | .eigentum _ => .haushalt
  | _, _ => .haushalt

/-- **Die Liste:** die Abgaben, deren Bedingung erfüllt ist, in der Reihenfolge von `Name.alle`, mit Betrag und
    Schuldner. -/
def abgaben (l : Lebenslage) : List Abgabe :=
  Name.alle.filterMap fun n =>
    if bedingung n l then some ⟨n, betrag n l, schuldnerVon n l⟩ else none

/-- Die Namen der Liste. -/
def namen (l : Lebenslage) : List Name := (abgaben l).map (·.name)

/-- Der Posten einer Abgabe in der Liste (`none`: nicht in der Liste). -/
def posten (n : Name) (l : Lebenslage) : Option Abgabe := (abgaben l).find? fun a => a.name == n

/-- Summe der berechenbaren Posten (nicht berechenbare zählen nicht, sie sind keine Null). -/
def summeBekannt (as : List Abgabe) : Nat :=
  (as.map fun a => match a.betrag with | .cent n => n | .nichtBerechenbar _ => 0).foldl (· + ·) 0

/-- Alle Posten sind berechenbar. -/
def vollstaendig (as : List Abgabe) : Bool :=
  as.all fun a => match a.betrag with | .cent _ => true | .nichtBerechenbar _ => false

/-- Die nicht berechenbaren Posten mit ihrem Grund. -/
def luecken (as : List Abgabe) : List (Name × Grund) :=
  as.filterMap fun a => match a.betrag with | .cent _ => none | .nichtBerechenbar g => some (a.name, g)

/-! ## Lesarten von „treffen mich“ -/

/-- Welche Posten die Summe der Liste zählt (Lesart, Annahme 3). -/
inductive Lesart where
  /-- Alle Posten der Liste. -/
  | alle
  /-- Nur die Abgaben, die der Haushalt selbst schuldet (nicht die im Preis überwälzten). -/
  | nurGeschuldete
  /-- Nur die laufenden Abgaben (nicht an einzelne Vorgänge geknüpft). -/
  | nurLaufende
  /-- Nur laufende und vom Haushalt selbst geschuldete Abgaben. -/
  | laufendeGeschuldete
  deriving DecidableEq, Repr

/-- Ob die Lesart den Posten zählt. -/
def Lesart.zaehlt : Lesart → Abgabe → Bool
  | .alle, _ => true
  | .nurGeschuldete, a => a.schuldner == .haushalt
  | .nurLaufende, a => a.name.rhythmus == .laufend
  | .laufendeGeschuldete, a => a.schuldner == .haushalt && a.name.rhythmus == .laufend

/-- Die Summe der berechenbaren Posten nach einer Lesart. -/
def summeNach (le : Lesart) (as : List Abgabe) : Nat := summeBekannt (as.filter le.zaehlt)

/-! ## Zeilen von `site/steuern.json` -/

/-- Die Zeile von `site/steuern.json` (Feld `name`), in der die Abgabe für das Land steht; `none`, wo die Seite
    für das Land keine Zeile hat (Zeilen nach Wortlaut des Namens in der Datei). -/
def Name.zeile : Name → Bundesland → Option String
  | .lohnsteuerJahresrechnung, _ => some "Lohnsteuer"
  | .umsatzsteuer, _ => some "Umsatzsteuer"
  | .mineraloelsteuer, _ => some "Mineralölsteuer"
  | .co2Bepreisung, _ => some "CO2-Bepreisung (nationaler Emissionszertifikatehandel)"
  | .versicherungssteuer, _ => some "Versicherungssteuer"
  | .motorbezogeneVersicherungssteuer, _ => some "Motorbezogene Versicherungssteuer"
  | .nova, _ => some "Normverbrauchsabgabe (NoVA)"
  | .grundsteuer, _ => some "Grundsteuer"
  | .hundeabgabe, .wien => some "Hundeabgabe (Wien)"
  | .hundeabgabe, .burgenland => some "Hundeabgabe (Burgenland)"
  | .hundeabgabe, .kaernten => some "Hundeabgabe (Kärnten)"
  | .hundeabgabe, .niederoesterreich => some "Hundeabgabe (Niederösterreich)"
  | .hundeabgabe, .oberoesterreich => some "Hundeabgabe (Oberösterreich)"
  | .hundeabgabe, .salzburg => some "Hundesteuer (Stadt Salzburg)"
  | .hundeabgabe, .steiermark => some "Hundeabgabe (Steiermark)"
  | .hundeabgabe, .tirol => some "Hundesteuer (Tirol)"
  | .hundeabgabe, .vorarlberg => none
  | .wasserbezugsgebuehr, .wien => some "Wasserbezugsgebühr (Wien)"
  | .wasserbezugsgebuehr, .kaernten => some "Wasseranschlussbeitrag und Wasserbezugsgebühren (Kärnten)"
  | .wasserbezugsgebuehr, .niederoesterreich => some "Wasserversorgungsabgaben und Wassergebühren (Niederösterreich)"
  | .wasserbezugsgebuehr, .salzburg =>
    some "Benützungsgebühren für Trinkwasserversorgung und Abwasserbeseitigung (Salzburg)"
  | .wasserbezugsgebuehr, _ => none
  | .abfallgebuehr, .wien => some "Abfallabgabe (Wien)"
  | .abfallgebuehr, .burgenland => some "Abfallbeiträge und Entgelte (Burgenland)"
  | .abfallgebuehr, .kaernten => some "Abfallgebühren (Kärnten)"
  | .abfallgebuehr, .niederoesterreich => some "Abfallwirtschaftsgebühr (Niederösterreich)"
  | .abfallgebuehr, .oberoesterreich => some "Abfallgebühr (Oberösterreich)"
  | .abfallgebuehr, .salzburg => some "Abfallwirtschaftsgebühr (Salzburg)"
  | .abfallgebuehr, .steiermark => some "Abfallgebühr (Steiermark)"
  | .abfallgebuehr, .tirol => some "Abfallgebühren (Tirol)"
  | .abfallgebuehr, .vorarlberg => some "Abfallgebühr (Vorarlberg)"
  | .orfBeitrag, _ => some "ORF-Beitrag"
  | .ortstaxe, .wien => some "Ortstaxe (Wien)"
  | .ortstaxe, .burgenland => some "Ortstaxe (Burgenland)"
  | .ortstaxe, .kaernten => some "Aufenthaltsabgabe samt Infrastruktur- und Mobilitätsbeitrag (Kärnten)"
  | .ortstaxe, .niederoesterreich => some "Nächtigungstaxe (Niederösterreich)"
  | .ortstaxe, .oberoesterreich => some "Ortstaxe (Oberösterreich)"
  | .ortstaxe, .salzburg => some "Nächtigungsabgabe (Salzburg)"
  | .ortstaxe, .steiermark => some "Nächtigungsabgabe (Steiermark)"
  | .ortstaxe, .tirol => some "Aufenthaltsabgabe (Tirol)"
  | .ortstaxe, .vorarlberg => some "Gästetaxe (Vorarlberg)"
  | .zoll, _ => some "Ein- und Ausfuhrzölle"
  | .einfuhrumsatzsteuer, _ => some "Einfuhrumsatzsteuer"
  | .parkabgabe, .wien => some "Parkometerabgabe (Wien)"
  | .parkabgabe, .burgenland => some "Kurzparkzonengebühr (Burgenland)"
  | .parkabgabe, .kaernten => some "Kurzparkzonengebühr und Parkgebühr (Kärnten)"
  | .parkabgabe, .niederoesterreich => some "Kraftfahrzeugabstellabgabe (Niederösterreich)"
  | .parkabgabe, .oberoesterreich => some "Parkgebühr (Oberösterreich)"
  | .parkabgabe, .salzburg => some "Parkgebühr (Salzburg)"
  | .parkabgabe, .steiermark => some "Parkgebühr (Steiermark)"
  | .parkabgabe, .tirol => some "Parkabgabe (Tirol)"
  | .parkabgabe, .vorarlberg => some "Parkabgabe (Vorarlberg)"
  | .vignette, _ => some "Maut und Vignette (Bundesstraßen-Mautgesetz)"
  | .reisedokumentgebuehr, _ => some "Stempelgebühren (feste Gebühren für Schriften und Amtshandlungen)"
  | .elektrizitaetsabgabe, _ => some "Elektrizitätsabgabe"
  | .erdgasabgabe, _ => some "Erdgasabgabe"

/-- Zeilen von `site/steuern.json` mit Modul, die ein Haushalt zahlen kann, aber die Liste nicht aufruft, mit
    Grund. -/
def nichtInListe : List (String × String) :=
  [("Pensionsversicherungsbeitrag (ASVG)", "Sozialversicherungsbeitrag, in der Lohnsteuer-Jahresrechnung nur als Eingabe"),
   ("Krankenversicherungsbeitrag (ASVG)", "Sozialversicherungsbeitrag, in der Lohnsteuer-Jahresrechnung nur als Eingabe"),
   ("Arbeitslosenversicherungsbeitrag", "Sozialversicherungsbeitrag, in der Lohnsteuer-Jahresrechnung nur als Eingabe"),
   ("Wohnbauförderungsbeitrag", "Beitrag vom Lohn, im Modul nur als Tarifbeispiele, nicht je Haushalt"),
   ("Arbeiterkammerumlage", "Umlage vom Lohn, Höchstsatz je Jahr, kein Satz je Haushalt"),
   ("Einkommensteuer", "die Jahresrechnung für nichtselbständige Einkünfte steht unter Name.lohnsteuerJahresrechnung, andere Einkünfte nicht"),
   ("Kapitalertragsteuer", "Wertpapiere und Krypto gehören nicht zu dieser Lebenslage"),
   ("Immobilienertragsteuer", "Vorgang beim Verkauf, nicht Teil der Lebenslage"),
   ("Grunderwerbsteuer", "Vorgang beim Erwerb von Grundstücken (Vermoegen/Belastung)"),
   ("Gerichtsgebühren: Eintragungsgebühr im Grundbuch", "Vorgang beim Erwerb von Grundstücken (Vermoegen/Belastung)"),
   ("Gebühren für Rechtsgeschäfte (Rechtsgebühren)", "Wohnraummiete ist gebührenfrei (§ 33 TP 5 Abs 4 Z 1 GebG)"),
   ("Tabaksteuer", "kein Haushaltsposten der Lebenslage"),
   ("Alkoholsteuer", "kein Haushaltsposten der Lebenslage"),
   ("Biersteuer", "kein Haushaltsposten der Lebenslage"),
   ("Kraftfahrzeugsteuer", "nur bei Zulassung ohne Haftpflichtversicherung (KfzStG), nicht der Regelfall"),
   ("Flugabgabe", "Vorgang bei Flügen ab Österreich, nicht Teil der Lebenslage"),
   ("Paketsteuer", "Schuldner ist der Händler, nicht der Haushalt"),
   ("Abwassergebühr und Kanaleinmündungsgebühr (Wien)", "Modul rechnet Beitrag und Obergrenzen, keine Benützungsgebühr je Haushalt"),
   ("Kommunalsteuer", "Abgabe des Arbeitgebers"),
   ("Gebrauchsabgabe (Wien)", "Abgabe für Sondernutzung des öffentlichen Grundes, nicht Teil der Lebenslage")]

/-- Zeilen von `site/steuern.json` ohne Modul, die einen Haushalt treffen können (ohne die abgeschafften), mit
    Grund. -/
def nichtModelliert : List (String × String) :=
  [("Umlage der Länderkammern der Ziviltechniker", "ohne Modul, trifft nur Kammermitglieder"),
   ("Jahresbeiträge der Rechtsanwaltskammern", "ohne Modul, trifft nur Kammermitglieder")]

/-! ## Sätze -/

/-- Zu jeder Abgabe gibt es genau einen Posten, wenn ihre Bedingung erfüllt ist: Die Namen der Liste sind die
    Namen von `Name.alle`, die die Bedingung erfüllen. -/
theorem namen_eq_filter (l : Lebenslage) : namen l = Name.alle.filter fun n => bedingung n l := by
  unfold namen abgaben
  induction Name.alle with
  | nil => rfl
  | cons n ns ih =>
    by_cases h : bedingung n l = true <;> simp [h, ih]

/-- Ausgewiesen (folgt aus der Definition von `abgaben` mit `bedingung`): Eine Abgabe steht in der Liste genau
    dann, wenn ihre Bedingung erfüllt ist. -/
theorem in_liste_iff (n : Name) (l : Lebenslage) : n ∈ namen l ↔ bedingung n l = true := by
  rw [namen_eq_filter]
  simp [List.mem_filter, mem_alle]

/-- Die Namen der Liste kommen höchstens einmal vor (kein Posten doppelt). -/
theorem namen_nodup (l : Lebenslage) : (namen l).Nodup := by
  rw [namen_eq_filter]
  apply List.Pairwise.filter
  decide

/-- Die Liste hat nie mehr als 20 Posten. -/
theorem laenge_hoechstens_20 (l : Lebenslage) : (abgaben l).length ≤ 20 := by
  have h : (namen l).length = (abgaben l).length := by simp [namen]
  rw [← h, namen_eq_filter]
  have := List.length_filter_le (fun n => bedingung n l) Name.alle
  simpa [Name.alle] using this

/-- Ausgewiesen: Die Lohnsteuer steht in der Liste, wenn ein Einkommen aus nichtselbständiger Arbeit angegeben
    ist. -/
theorem lohnsteuer_in_liste (l : Lebenslage) : Name.lohnsteuerJahresrechnung ∈ namen l ↔ l.lohn.isSome = true := by
  rw [in_liste_iff]; rfl

/-- Ausgewiesen: Die Hundeabgabe steht in der Liste, wenn die Lebenslage einen Hund hat. -/
theorem hundeabgabe_in_liste (l : Lebenslage) : Name.hundeabgabe ∈ namen l ↔ l.hunde ≠ [] := by
  rw [in_liste_iff]; simp [bedingung]

/-- Ausgewiesen: Die Parkabgabe steht in der Liste, wenn ein Pkw da ist, der in einer Kurzparkzone parkt. -/
theorem parkabgabe_in_liste (l : Lebenslage) :
    Name.parkabgabe ∈ namen l ↔ ∃ p, l.pkw = some p ∧ p.parken.isSome = true := by
  rw [in_liste_iff]
  unfold bedingung
  cases h : l.pkw <;> simp [h]

/-- Ausgewiesen: Die motorbezogene Versicherungssteuer steht in der Liste, wenn ein Pkw da ist. -/
theorem motorbezogene_in_liste (l : Lebenslage) :
    Name.motorbezogeneVersicherungssteuer ∈ namen l ↔ l.pkw.isSome = true := by
  rw [in_liste_iff]; rfl

/-- Ausgewiesen: Die NoVA steht in der Liste, wenn der Pkw im Jahr als Neuwagen gekauft wird. -/
theorem nova_in_liste (l : Lebenslage) :
    Name.nova ∈ namen l ↔ ∃ p, l.pkw = some p ∧ p.kauf.isSome = true := by
  rw [in_liste_iff]
  unfold bedingung
  cases h : l.pkw <;> simp [h]

/-- Ausgewiesen: Die Vignette steht in der Liste, wenn ein Pkw da ist, für den eine Vignette gekauft wird. -/
theorem vignette_in_liste (l : Lebenslage) :
    Name.vignette ∈ namen l ↔ ∃ p, l.pkw = some p ∧ p.vignette.isSome = true := by
  rw [in_liste_iff]
  unfold bedingung
  cases h : l.pkw <;> simp [h]

/-- Ausgewiesen: Die Mineralölsteuer steht in der Liste, wenn ein Pkw da ist, der tankt. -/
theorem mineraloelsteuer_in_liste (l : Lebenslage) :
    Name.mineraloelsteuer ∈ namen l ↔ ∃ p, l.pkw = some p ∧ p.tankfuellungen ≠ [] := by
  rw [in_liste_iff]
  unfold bedingung tankt
  cases h : l.pkw <;> simp [h]

/-- Ausgewiesen: Die CO2-Bepreisung steht in der Liste, wenn ein Pkw da ist, der tankt. -/
theorem co2_in_liste (l : Lebenslage) :
    Name.co2Bepreisung ∈ namen l ↔ ∃ p, l.pkw = some p ∧ p.tankfuellungen ≠ [] := by
  rw [in_liste_iff]
  unfold bedingung tankt
  cases h : l.pkw <;> simp [h]

/-- Ausgewiesen: Die Umsatzsteuer steht in der Liste, wenn der Haushalt einkauft, tankt oder Strom oder Gas
    bezieht. -/
theorem umsatzsteuer_in_liste (l : Lebenslage) :
    Name.umsatzsteuer ∈ namen l ↔
      (l.einkaeufe ≠ [] ∨ tankt l = true ∨ l.strom.isSome = true ∨ l.gas.isSome = true) := by
  rw [in_liste_iff]
  simp [bedingung, or_assoc]

/-- Ausgewiesen: Die Versicherungssteuer steht in der Liste, wenn eine Versicherung besteht oder ein Pkw da ist
    (dann die Haftpflichtversicherung). -/
theorem versicherungssteuer_in_liste (l : Lebenslage) :
    Name.versicherungssteuer ∈ namen l ↔ (l.versicherungen ≠ [] ∨ l.pkw.isSome = true) := by
  rw [in_liste_iff]
  simp [bedingung]

/-- Ausgewiesen: Die Ortstaxe steht in der Liste, wenn der Haushalt im Inland urlaubt. -/
theorem ortstaxe_in_liste (l : Lebenslage) : Name.ortstaxe ∈ namen l ↔ l.urlaub.isSome = true := by
  rw [in_liste_iff]; rfl

/-- Ausgewiesen: Zoll und Einfuhrumsatzsteuer stehen in der Liste, wenn aus dem Ausland bestellt wird. -/
theorem einfuhr_in_liste (l : Lebenslage) :
    (Name.zoll ∈ namen l ↔ l.bestellungen ≠ []) ∧ (Name.einfuhrumsatzsteuer ∈ namen l ↔ l.bestellungen ≠ []) := by
  constructor <;> (rw [in_liste_iff]; simp [bedingung])

/-- Ausgewiesen: Die Elektrizitätsabgabe steht in der Liste, wenn der Haushalt Strom bezieht, die Erdgasabgabe,
    wenn er Gas bezieht. -/
theorem energieabgaben_in_liste (l : Lebenslage) :
    (Name.elektrizitaetsabgabe ∈ namen l ↔ l.strom.isSome = true) ∧
    (Name.erdgasabgabe ∈ namen l ↔ l.gas.isSome = true) := by
  constructor <;> (rw [in_liste_iff]; rfl)

/-- Ausgewiesen: Die Gebühr für ein Reisedokument steht in der Liste, wenn ein Reisedokument beantragt wird. -/
theorem reisedokument_in_liste (l : Lebenslage) :
    Name.reisedokumentgebuehr ∈ namen l ↔ l.reisedokumente ≠ [] := by
  rw [in_liste_iff]; simp [bedingung]

/-- Ausgewiesen: Der ORF-Beitrag steht in der Liste, wenn die Adresse beitragspflichtig ist und einen
    Beitragsschuldner hat. -/
theorem orf_in_liste (l : Lebenslage) : Name.orfBeitrag ∈ namen l ↔ orfPflichtig l = true := by
  rw [in_liste_iff]; rfl

/-- Ausgewiesen: Grundsteuer, Wasserbezugsgebühr und Abfallgebühr stehen immer in der Liste (der Eigentümer
    schuldet sie, der Mieter trägt sie über die Betriebskosten). -/
theorem gemeindeabgaben_immer (l : Lebenslage) :
    Name.grundsteuer ∈ namen l ∧ Name.wasserbezugsgebuehr ∈ namen l ∧ Name.abfallgebuehr ∈ namen l := by
  refine ⟨?_, ?_, ?_⟩ <;> (rw [in_liste_iff]; rfl)

/-- Die Abgaben, die am Pkw hängen (Kfz-Abgaben): Mineralölsteuer, CO2-Bepreisung, motorbezogene
    Versicherungssteuer, NoVA, Parkabgabe und Vignette. -/
def kfzAbgaben : List Name :=
  [.mineraloelsteuer, .co2Bepreisung, .motorbezogeneVersicherungssteuer, .nova, .parkabgabe, .vignette]

/-- **Befund (Modellfolge, folgt aus `bedingung`):** Ohne Pkw enthält die Liste keine Kfz-Abgaben (Mineralölsteuer,
    CO2-Bepreisung, motorbezogene Versicherungssteuer, NoVA, Parkabgabe, Vignette). Im Modell hängen Tankfüllungen, Kauf,
    Parken und Vignette am Pkw (Annahme: kein Mietwagen, keine Fahrten im Pkw anderer). Das ist keine Aussage darüber,
    dass ein Haushalt ohne Pkw nie Mineralölsteuer oder CO2-Kosten trägt: Heizöl, Flüssiggas und Treibstoff im Preis anderer
    Waren sind nicht modelliert. -/
theorem ohne_pkw_keine_kfz_abgaben (l : Lebenslage) (h : l.pkw = none) :
    ∀ n ∈ kfzAbgaben, n ∉ namen l := by
  intro n hn hmem
  rw [in_liste_iff] at hmem
  simp [kfzAbgaben] at hn
  rcases hn with rfl | rfl | rfl | rfl | rfl | rfl <;> simp [bedingung, tankt, h] at hmem

/-- **Befund (Gegenstück, Nicht-Leerheit):** Mit Pkw, Kauf, Tankfüllung, Parken und Vignette stehen alle sechs
    Kfz-Abgaben in der Liste; die Liste kann also auch Kfz-Abgaben enthalten. -/
theorem mit_pkw_alle_kfz_abgaben (l : Lebenslage) (p : Kfz) (hp : l.pkw = some p) (k : Kauf)
    (hk : p.kauf = some k) (f : NEHG.Literpreis.Tankfuellung) (hf : f ∈ p.tankfuellungen)
    (pk : Parken) (hpk : p.parken = some pk) (v : BStMG.Vignette.Vignette × Datum) (hv : p.vignette = some v) :
    ∀ n ∈ kfzAbgaben, n ∈ namen l := by
  intro n hn
  rw [in_liste_iff]
  have hne : p.tankfuellungen.isEmpty = false := by
    cases hl : p.tankfuellungen with
    | nil => rw [hl] at hf; simp at hf
    | cons a as => rfl
  simp [kfzAbgaben] at hn
  rcases hn with rfl | rfl | rfl | rfl | rfl | rfl <;> simp [bedingung, tankt, hp, hk, hpk, hv, hne]

/-- **Befund (Kein Betrag ohne Preisgrundlage):** Hat eine Vignette zum Tag des Erwerbs keine Preisgrundlage, ist der
    Betrag in der Liste `nichtBerechenbar`, nicht null und nicht der Preis eines anderen Jahres. -/
theorem vignette_ohne_preisgrundlage (l : Lebenslage) (p : Kfz) (hp : l.pkw = some p)
    (v : BStMG.Vignette.Vignette) (d : Datum) (hv : p.vignette = some (v, d))
    (h : BStMG.Vignette.preisgrundlage d v = none) :
    vignetteBetrag l = .nichtBerechenbar .satzNichtGelesen := by
  simp [vignetteBetrag, hp, hv, h]

/-- **Befund (Mieter, Modellfolge):** Die Liste eines Mieters ist im Modell nie vollständig: Die Grundsteuer steht in
    der Liste (im Modell trägt sie der Mieter über die Betriebskosten, Annahme 2), aber der Einheitswert und der Hebesatz
    des Hauses sind keine Eingaben der Lebenslage, ihr Betrag ist `nichtBerechenbar`. Das folgt aus dem Aufbau der
    Lebenslage, nicht aus dem Gesetz: Es sagt nichts darüber, ob und wie viel Grundsteuer ein Mieter zahlt (das hängt vom
    Vertrag und von § 21 MRG ab, `GrStG.Steuer.abwaelzung`); ein Betrag für den Mieter wäre eine Lesart des Anteils an den
    Betriebskosten, die das Modell nicht trifft. -/
theorem mieter_nie_vollstaendig (l : Lebenslage) (h : l.wohnen = .miete) : vollstaendig (abgaben l) = false := by
  have hm : (⟨.grundsteuer, betrag .grundsteuer l, schuldnerVon .grundsteuer l⟩ : Abgabe) ∈ abgaben l := by
    unfold abgaben
    rw [List.mem_filterMap]
    exact ⟨.grundsteuer, by simp [Name.alle], by simp [bedingung]⟩
  have hb : betrag .grundsteuer l = .nichtBerechenbar .eingabeFehlt := by
    simp [betrag, grundsteuerBetrag, h]
  cases hv : vollstaendig (abgaben l) with
  | false => rfl
  | true =>
    unfold vollstaendig at hv
    rw [List.all_eq_true] at hv
    have := hv _ hm
    simp [hb] at this

/-- Dasselbe für die Lohnsteuer: für ein Kalenderjahr außer 2026 und 2027 liegen Tarif und Absetzbeträge nicht vor. -/
theorem lohnsteuer_andere_jahre (l : Lebenslage) (f : EStG.Lohnsteuer.Jahresfall) (hf : l.lohn = some f)
    (h1 : l.jahr ≠ 2026) (h2 : l.jahr ≠ 2027) :
    lohnsteuerBetrag l = .nichtBerechenbar .satzNichtGelesen := by
  simp [lohnsteuerBetrag, hf, h1, h2]

/-- In Vorarlberg wurde für die Hundeabgabe kein Landesgesetz gefunden: Der Betrag ist `nichtBerechenbar`, nicht
    null. Das gilt für jeden Hund und jeden eingegebenen Satz. -/
theorem hund_vorarlberg (l : Lebenslage) (h : Hund) (s : Nat) (hl : l.land = .vorarlberg)
    (hs : l.hundesatzCent = some s) :
    hundBetrag l h = .nichtBerechenbar .keinLandesgesetzGefunden := by
  simp [hundBetrag, hs, hl, GemeindeAbg.Hundeabgabe.abgabe, landVon]

/-- Die Grenzen der Preisgrundlage der Vignette, am Beispiel: die Jahresvignette 2027 hat beim Erwerb bis Ende 2027 einen
    Preis, ab 2028 keinen. Die Fälle der Lohnsteuer und der Hundeabgabe in Vorarlberg stehen in `lohnsteuer_andere_jahre`
    und `hund_vorarlberg`. -/
theorem vignette_preisgrundlage_grenzen :
    (BStMG.Vignette.preisgrundlage ⟨2026, 12, 1⟩ (BStMG.Vignette.jahresvignette 2027)).isSome = true ∧
    (BStMG.Vignette.preisgrundlage ⟨2027, 12, 31⟩ (BStMG.Vignette.jahresvignette 2027)).isSome = true ∧
    BStMG.Vignette.preisgrundlage ⟨2028, 1, 1⟩ (BStMG.Vignette.jahresvignette 2027) = none := by
  decide

/-- Die Summe der Beträge ist genau dann eine Zahl, wenn jeder Betrag eine Zahl ist. -/
theorem summeBetrag_cent_iff (bs : List Betrag) :
    (∃ n, summeBetrag bs = .cent n) ↔ ∀ b ∈ bs, ∃ m, b = .cent m := by
  have key : ∀ (acc : Betrag) (bs : List Betrag),
      (∃ n, bs.foldl Betrag.plus acc = .cent n) ↔ ((∃ a, acc = .cent a) ∧ ∀ b ∈ bs, ∃ m, b = .cent m) := by
    intro acc bs
    induction bs generalizing acc with
    | nil => simp
    | cons b bs ih =>
      simp only [List.foldl_cons, ih, List.mem_cons, forall_eq_or_imp]
      cases acc with
      | nichtBerechenbar g => simp [Betrag.plus]
      | cent a =>
        cases b with
        | nichtBerechenbar g => simp [Betrag.plus]
        | cent m => simp [Betrag.plus]
  unfold summeBetrag
  rw [key]
  simp

/-- Hilfssatz: Das Filtern einer Liste kann die Summe der berechenbaren Posten nie vergrößern. -/
theorem summeBekannt_filter_le (p : Abgabe → Bool) (as : List Abgabe) :
    summeBekannt (as.filter p) ≤ summeBekannt as := by
  have key : ∀ (as : List Abgabe) (acc : Nat),
      ((as.filter p).map fun a => match a.betrag with | .cent n => n | .nichtBerechenbar _ => 0).foldl (· + ·) acc ≤
      (as.map fun a => match a.betrag with | .cent n => n | .nichtBerechenbar _ => 0).foldl (· + ·) acc := by
    intro as
    induction as with
    | nil => intro acc; simp
    | cons a as ih =>
      intro acc
      by_cases h : p a = true
      · simp only [List.filter_cons, h, ite_true, List.map_cons, List.foldl_cons]
        exact ih _
      · simp only [List.filter_cons, h, List.map_cons, List.foldl_cons]
        have := ih acc
        have h2 : ∀ (as : List Abgabe) (x y : Nat), x ≤ y →
            (as.map fun a => match a.betrag with | .cent n => n | .nichtBerechenbar _ => 0).foldl (· + ·) x ≤
            (as.map fun a => match a.betrag with | .cent n => n | .nichtBerechenbar _ => 0).foldl (· + ·) y := by
          intro as
          induction as with
          | nil => intro x y hxy; simpa using hxy
          | cons b bs ihb => intro x y hxy; simp only [List.map_cons, List.foldl_cons]; exact ihb _ _ (by omega)
        refine Nat.le_trans this (h2 as acc _ ?_)
        omega
  exact key as 0

/-- **Befund (Lesarten):** Zählt man nur die laufenden Abgaben, ist die Summe nie höher als die der ganzen Liste. -/
theorem lesart_nur_laufende_le (as : List Abgabe) : summeNach .nurLaufende as ≤ summeNach .alle as := by
  have h : as.filter Lesart.alle.zaehlt = as := by simp [Lesart.zaehlt]
  unfold summeNach
  rw [h]
  exact summeBekannt_filter_le _ as

/-- **Befund (Lesarten):** Zählt man nur die vom Haushalt selbst geschuldeten Abgaben, ist die Summe nie höher als
    die der ganzen Liste. -/
theorem lesart_geschuldete_le (as : List Abgabe) : summeNach .nurGeschuldete as ≤ summeNach .alle as := by
  have h : as.filter Lesart.alle.zaehlt = as := by simp [Lesart.zaehlt]
  unfold summeNach
  rw [h]
  exact summeBekannt_filter_le _ as

/-- **Befund (Umsatzsteuer auf Steuern):** Beim Tanken ist die Umsatzsteuer der Tankfüllung nie kleiner als die
    Umsatzsteuer auf den Produktpreis plus die Umsatzsteuer auf Mineralölsteuer und CO2-Kosten, jede für sich
    abgerundet: Das Entgelt umfasst beide Abgaben (§ 4 Abs 1 UStG, `NEHG.Literpreis.ust_auf_summe`); die
    Umsatzsteuer trifft also auch Steuern. -/
theorem ust_auf_abgaben_enthalten (f : NEHG.Literpreis.Tankfuellung) :
    UStG.Steuersatz.steuer .normal f.produktCent +
      UStG.Steuersatz.steuer .normal (NEHG.Literpreis.abgabenCent f) ≤ NEHG.Literpreis.ustCent f := by
  have h := (NEHG.Literpreis.ust_auf_summe f).1
  rw [h]
  simp only [UStG.Steuersatz.steuer, UStG.Steuersatz.Satz.promille]
  omega

/-- Eine Gutschrift der Jahresrechnung (Steuer nicht positiv) zählt in der Liste als null Cent (**Lesart**, Dateikopf):
    Die Liste hat keine negative Abgabe, eine Erstattung mindert die Summe nicht. Für das Kalenderjahr 2026; für 2027 gilt
    dasselbe mit den Werten von 2027. -/
theorem lohnsteuer_gutschrift_null (l : Lebenslage) (f : EStG.Lohnsteuer.Jahresfall) (hf : l.lohn = some f)
    (hj : l.jahr = 2026)
    (h : (EStG.Lohnsteuer.rechne EStG.Tarif.tarif2026 EStG.Absetzbetraege.betraege2026
      EStG.Sonderzahlungen.werte2026 f).steuer ≤ 0) :
    lohnsteuerBetrag l = .cent 0 := by
  simp only [lohnsteuerBetrag, hf, hj, ite_true]
  rw [Int.toNat_of_nonpos h]

/-- Die NoVA für ein Kalenderjahr vor 2022 nennt die Liste nicht (die Werte des Tarifs gelten für Jahre ab 2022). -/
theorem nova_vor_2022 (l : Lebenslage) (p : Kfz) (hp : l.pkw = some p) (k : Kauf) (hk : p.kauf = some k)
    (hj : l.jahr < 2022) : novaBetrag l = .nichtBerechenbar .satzNichtGelesen := by
  simp [novaBetrag, hp, hk, hj]

/-- Wiener Hundeabgabe: Gibt der Hund einen Befreiungsgrund an, nennt die Liste keinen Betrag (die Befreiungen des § 4 HAG
    sind nicht modelliert), weder den Satz noch null. -/
theorem hund_wien_befreiung (l : Lebenslage) (h : Hund) (s : Nat) (hl : l.land = .wien)
    (hs : l.hundesatzCent = some s) (hg : h.hund.grund.isSome = true) :
    hundBetrag l h = .nichtBerechenbar .modulOhneBetrag := by
  simp [hundBetrag, hs, hl, hg]

/-- Einfuhren ab Juli 2028 haben keine gelesene Rechtslage der Wertfreigrenze. -/
theorem bestellRechtslage_ab_juli_2028 (b : Bestellung) (h : 202807 ≤ b.jahr * 100 + b.monat) :
    bestellRechtslage b = none := by
  unfold bestellRechtslage Einfuhr.Zoll.rechtslageAm Einfuhr.Zoll.monat
  have h1 : ¬ (b.jahr * 100 + b.monat < 2026 * 100 + 7) := by omega
  have h2 : ¬ (b.jahr * 100 + b.monat < 2028 * 100 + 7) := by omega
  simp [h1, h2]

/-- Zoll und Einfuhrumsatzsteuer sind nie eine Zahl, wenn eine Bestellung der Lebenslage ohne gelesene Rechtslage ist
    (Einfuhr ab Juli 2028). -/
theorem zoll_ohne_rechtslage (l : Lebenslage) (b : Bestellung) (hb : b ∈ l.bestellungen)
    (h : bestellRechtslage b = none) : (∀ n, zollBetrag l ≠ .cent n) ∧ (∀ n, eustBetrag l ≠ .cent n) := by
  constructor
  · intro n hn
    obtain ⟨m, hm⟩ := (summeBetrag_cent_iff _).1 ⟨n, hn⟩ _ (List.mem_map.mpr ⟨b, hb, rfl⟩)
    simp [h] at hm
  · intro n hn
    obtain ⟨m, hm⟩ := (summeBetrag_cent_iff _).1 ⟨n, hn⟩ _ (List.mem_map.mpr ⟨b, hb, rfl⟩)
    simp [h] at hm

/-- Die CO2-Kosten sind nie eine Zahl, wenn der Pkw eine Tankfüllung mit einer Ware hat, die die Liste nicht rechnet
    (zum Beispiel Heizöl): Es gibt keine Null als Ersatz. -/
theorem co2_nur_modellierte_ware (l : Lebenslage) (p : Kfz) (hp : l.pkw = some p)
    (f : NEHG.Literpreis.Tankfuellung) (hf : f ∈ p.tankfuellungen) (hw : tankwareModelliert f.ware = false) :
    ∀ n, co2Betrag l ≠ .cent n := by
  intro n hn
  simp only [co2Betrag, hp] at hn
  obtain ⟨m, hm⟩ := (summeBetrag_cent_iff _).1 ⟨n, hn⟩ _ (List.mem_map.mpr ⟨f, hf, rfl⟩)
  simp [hw] at hm

/-- Wiener Parkometerabgabe: Eine Zeiteinheit von null Minuten ist keine Eingabe (es gibt keine Abgabe von null Cent durch
    Division durch null), außerhalb einer Kurzparkzone regelt das Gesetz nichts, ein einspuriges Fahrzeug zahlt nichts. -/
theorem park_wien_grenzfaelle (l : Lebenslage) (p : Kfz) (hp : l.pkw = some p) (pk : Parken) (hpk : p.parken = some pk)
    (satz : Nat) (hs : pk.satzCent = some satz) (hl : l.land = .wien) :
    (pk.fahrzeug.mehrspurig = true → pk.ort = .kurzparkzone → pk.fahrzeug.grund = none → pk.tarifEinheitMinuten = 0 →
      parkenBetrag l = .nichtBerechenbar .eingabeFehlt) ∧
    (pk.fahrzeug.mehrspurig = true → pk.ort = .ausserhalb →
      parkenBetrag l = .nichtBerechenbar .landesgesetzRegeltNicht) ∧
    (pk.fahrzeug.mehrspurig = false → parkenBetrag l = .cent 0) := by
  refine ⟨?_, ?_, ?_⟩
  · intro h1 h2 h3 h4
    simp [parkenBetrag, hp, hpk, hs, hl, h1, h2, h3, h4]
  · intro h1 h2
    simp [parkenBetrag, hp, hpk, hs, hl, h1, h2]
  · intro h1
    simp [parkenBetrag, hp, hpk, hs, hl, h1]

end AustrianLawLean.Abgaben.Lebenslage
