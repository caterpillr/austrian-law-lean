import AustrianLawLean.VoBG.Einleitung
import AustrianLawLean.VoBG.Eintragung
import AustrianLawLean.VAbstG.Volksabstimmung

/-!
# Fall 7.12: Radwege jetzt, knapp an 100 000 vorbei

## Sachverhalt

Eine Initiative sammelt Unterschriften für das Volksbegehren „Radwege jetzt“ (ein Bundesgesetz über die
Förderung von Radwegen). Für die Einleitung braucht sie ein Promille der Wohnbevölkerung nach der
letzten Registerzählung (Beispielzahl: 9 100 000, also 9 100 Unterstützungserklärungen); sie sammelt
9 100, der Einleitungsantrag wird bewilligt. Die Entscheidung wird am Montag, 1. März 2027 verlautbart
und nennt als Stichtag ebenfalls den 1. März 2027. Der Eintragungszeitraum läuft von Montag, 3. Mai 2027
bis Dienstag, 11. Mai 2027; weil Christi Himmelfahrt (Donnerstag, 6. Mai 2027) hineinfällt, sind es
neun statt acht Tage.

Am Ende zählt die Bundeswahlbehörde ohne vier Personen 99 997 gültige Eintragungen, verteilt über die
neun Länder (die Zahlen der Stimmberechtigten je Land sind erfundene Größenordnungen). Es bleiben vier
Personen, über die noch zu entscheiden ist:

* Anna lebt seit Jahren in Zürich, ist Österreicherin und hat vor dem Stichtag beantragt, in die
  Wählerevidenz ihrer Tiroler Heimatgemeinde eingetragen zu werden. Sie hat am 4. Mai online
  unterschrieben.
* Ben wird am 11. Mai 2027, dem letzten Tag des Eintragungszeitraums, sechzehn und hat an diesem
  Tag in Wien eingetragen.
* Clara ist von Wien nach Graz gezogen, und zwar im April 2027, nach dem Stichtag; sie hat in Graz
  eingetragen.
* Dora wird erst am 12. Mai 2027 sechzehn, einen Tag nach dem Ende, und hat trotzdem unterschrieben.

Erreicht das Volksbegehren die Schwelle des Art 41 Abs 2 B-VG? Was ändert sich, wenn Anna nie einen
Antrag gestellt hat? Bekommt der Bevollmächtigte seinen Kostenbeitrag zurück? Und darf Dora am
10. Oktober 2027 bei einer Volksabstimmung abstimmen?

## Was der Fall zeigt

Der Fall verbindet das Einleitungsverfahren (`VoBG/Einleitung.lean`), das Eintragungsverfahren und das
Ergebnis (`VoBG/Eintragung.lean`, angeschlossen an `NRWO/Wahlrecht.lean` und `BVG/Gesetzgebung.lean`)
und die Volksabstimmung (`VAbstG/Volksabstimmung.lean`).

* **Anna, Ben und Clara zählen, Dora nicht (`drei_zaehlen_dora_nicht`):** Stimmberechtigt ist, wer am
  letzten Tag des Eintragungszeitraums das Wahlrecht zum Nationalrat hat und zum Stichtag in der
  Wählerevidenz steht. Ben ist gerade noch sechzehn, Dora gerade nicht mehr. Der Wohnsitzwechsel von
  Clara nach dem Stichtag ändert nichts (`clara_wohnsitzwechsel`).
* **Genau 100 000 (`mit_den_vier_100000`):** 99 997 plus die drei sind 100 000, das Volksbegehren
  liegt vor und wird dem Nationalrat vorgelegt. Die Länder-Sechstel-Alternative spielt keine Rolle: In
  keinem Land liegt ein Sechstel vor (`kein_land_mit_sechstel`).
* **Variante ohne Antrag (`variante_anna_ohne_antrag`):** Ohne Antrag steht Anna nicht in der
  Wählerevidenz, die Zahl bleibt bei 99 999, ein Volksbegehren liegt nicht vor.
* **Rückerstattung (`rueckerstattung_bei_100000`, `variante_nichts_zurueck`):** Mit 100 000 überweist
  der Bund das Fünffache beider Kostenbeiträge (18 852 Euro nach dem Stand 1. 5. 2026); mit 99 999
  gar nichts, die 3 770,40 Euro sind verloren.
* **Dora:** Bei der Volksabstimmung zählt das Wahlrecht am Abstimmungstag (`dora_volksabstimmung`):
  Am 10. Oktober 2027 ist sie sechzehn und darf mitstimmen.
* **Zeitraum (`zeitraum_zulaessig`):** Neun Tage mit einem gesetzlichen Feiertag, mehr als acht Wochen
  nach der Verlautbarung, nicht an einem Wochenende (§ 6 Abs 3 und 4 VoBG).

## Verwendete Normen

RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen:
Bundes-Verfassungsgesetz Art 41 (`NOR40188242`), Art 45 (`NOR12002719`), Art 46 (`NOR40087982`);
Volksbegehrengesetz 2018 § 3 (`NOR40250987`), § 6 (`NOR40202848`), § 7 (`NOR40188250`), § 9
(`NOR40188252`), § 14 (`NOR40188257`), § 17 (`NOR40188260`); Wählerevidenzgesetz 2018 § 2
(`NOR40251002`), § 3 (`NOR40251003`); Volksabstimmungsgesetz 1972 § 2 (`NOR40137023`).

## Nicht modelliert

* Die Identitätsprüfung und die technische Abgabe (online oder bei der Gemeinde), die Frage, welchem
  Land Claras Eintragung nach dem Wohnsitzwechsel zugerechnet wird (für das Ergebnis hier ohne
  Bedeutung, das Gesetz sagt es nicht ausdrücklich), die Anfechtung der Feststellung beim
  Verfassungsgerichtshof, die Behandlung im Nationalrat.
* Die 99 997 weiteren Eintragungen sind nur als Zahlen je Land gegeben, nicht als einzelne Personen.
* Dass die Initiative beide Kostenbeiträge (685,40 Euro bei der Anmeldung, 3 085 Euro für die
  Durchführung) eingezahlt hat, wird angenommen.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Volksbegehren

open AVG.Fristen (Datum tagNr kalender2026)
open VoBG.Eintragung

/-- Stichtag und Verlautbarung: Montag, 1. März 2027. -/
def stichtag : Datum := ⟨2027, 3, 1⟩

/-- Letzter Tag des Eintragungszeitraums: Dienstag, 11. Mai 2027. -/
def letzterTag : Datum := ⟨2027, 5, 11⟩

/-- Stimmberechtigte je Land (Burgenland, Kärnten, Niederösterreich, Oberösterreich, Salzburg,
    Steiermark, Tirol, Vorarlberg, Wien); erfundene Größenordnungen, Summe 6 780 000. -/
def stimmberechtigte : List Nat :=
  [240000, 440000, 1330000, 1200000, 420000, 1000000, 560000, 290000, 1300000]

/-- Die 99 997 gültigen Eintragungen ohne die vier Personen, je Land. -/
def basis : List Nat := [1500, 8000, 20000, 18000, 6000, 14000, 8500, 4997, 19000]

/-- Anna: Österreicherin in Zürich, auf Antrag in der Wählerevidenz einer Tiroler Gemeinde (Land 6). -/
def anna : Einwohner :=
  { nummer := 1, land := 6, staatsbuerger := true, geburt := ⟨1988, 9, 14⟩,
    hauptwohnsitzImInland := false, auslandsAntrag := true }

/-- Ben: wird am 11. Mai 2027 sechzehn, Wien (Land 8). -/
def ben : Einwohner :=
  { nummer := 2, land := 8, staatsbuerger := true, geburt := ⟨2011, 5, 11⟩ }

/-- Clara: im April 2027 von Wien nach Graz gezogen (Land 5). -/
def clara : Einwohner :=
  { nummer := 3, land := 5, staatsbuerger := true, geburt := ⟨1995, 2, 3⟩ }

/-- Dora: wird am 12. Mai 2027 sechzehn, Wien (Land 8). -/
def dora : Einwohner :=
  { nummer := 4, land := 8, staatsbuerger := true, geburt := ⟨2011, 5, 12⟩ }

/-- Die Eintragungen je Land: die 99 997 der Basis plus die gültigen unter den Vermerken. -/
def zusammen (vs : List Einwohner) : List Nat :=
  List.zipWith (· + ·) basis (eintragungenJeLand 9 (gueltige stichtag letzterTag vs))

/-- Einleitung: Bei 9 100 000 Wohnbevölkerung genügen 9 100 gültige Unterstützungserklärungen, 9 099
    nicht (§ 3 Abs 2 VoBG). -/
theorem einleitung_promille :
    VoBG.Einleitung.ausreichend 9100000 9100 = true ∧
    VoBG.Einleitung.ausreichend 9100000 9099 = false := by decide

/-- Der Eintragungszeitraum 3. bis 11. Mai 2027 bei Verlautbarung am 1. März 2027 ist zulässig; ohne den
    Verlängerungstag (acht Tage, bis 10. Mai) wäre er es nicht. -/
theorem zeitraum_zulaessig :
    zeitraumZulaessig kalender2026 stichtag (tagNr 2027 5 3) (tagNr 2027 5 11) = true ∧
    zeitraumZulaessig kalender2026 stichtag (tagNr 2027 5 3) (tagNr 2027 5 10) = false := by decide

/-- Anna, Ben und Clara sind stimmberechtigt, Dora nicht (erst am 12. Mai sechzehn). -/
theorem drei_zaehlen_dora_nicht :
    stimmberechtigt stichtag letzterTag anna = true ∧ stimmberechtigt stichtag letzterTag ben = true ∧
    stimmberechtigt stichtag letzterTag clara = true ∧ stimmberechtigt stichtag letzterTag dora = false ∧
    (gueltige stichtag letzterTag [anna, ben, clara, dora]).length = 3 := by decide

/-- Clara zählt unabhängig davon, in welchem Land sie eingetragen ist (Wien oder Steiermark). -/
theorem clara_wohnsitzwechsel :
    stimmberechtigt stichtag letzterTag { clara with land := 8 } =
      stimmberechtigt stichtag letzterTag clara :=
  land_aendert_stimmberechtigung_nicht stichtag letzterTag clara 8

/-- Mit Anna, Ben und Clara (und Doras ungültiger Unterschrift) sind es genau 100 000 Eintragungen:
    ein Volksbegehren im Sinn des Art 41 Abs 2 liegt vor, auf dem Weg der 100 000. -/
theorem mit_den_vier_100000 :
    (zusammen [anna, ben, clara, dora]).sum = 100000 ∧
    feststellung stimmberechtigte (zusammen [anna, ben, clara, dora]) = .vorliegtBundesweit := by decide

/-- In keinem Land liegt ein Sechstel der Stimmberechtigten vor, die Alternative des Art 41 Abs 2
    greift nicht. -/
theorem kein_land_mit_sechstel :
    BVG.Gesetzgebung.laenderMitSechstel ((zusammen [anna, ben, clara, dora]).zip stimmberechtigte) = 0 := by
  decide

/-- Variante: Ohne Antrag steht Anna nicht in der Wählerevidenz, es bleiben 99 999 Eintragungen, ein
    Volksbegehren liegt nicht vor. -/
theorem variante_anna_ohne_antrag :
    let anna' := { anna with auslandsAntrag := false }
    stimmberechtigt stichtag letzterTag anna' = false ∧
    (zusammen [anna', ben, clara, dora]).sum = 99999 ∧
    feststellung stimmberechtigte (zusammen [anna', ben, clara, dora]) = .liegtNichtVor := by decide

/-- Rückerstattung bei 100 000 (ohne erfolgreiche Anfechtung): 18 852 Euro, das Fünffache von 3 085 Euro
    und 685,40 Euro (Stand 1. 5. 2026). -/
theorem rueckerstattung_bei_100000 :
    rueckerstattungCent kostenbeitragDurchfuehrungCent VoBG.Einleitung.kostenbeitragAnmeldungCent
      (feststellung stimmberechtigte (zusammen [anna, ben, clara, dora])) false = 1885200 := by decide

/-- Variante mit 99 999: nichts zurück. -/
theorem variante_nichts_zurueck :
    let anna' := { anna with auslandsAntrag := false }
    rueckerstattungCent kostenbeitragDurchfuehrungCent VoBG.Einleitung.kostenbeitragAnmeldungCent
      (feststellung stimmberechtigte (zusammen [anna', ben, clara, dora])) false = 0 := by decide

/-- Dora darf am 10. Oktober 2027 bei einer Volksabstimmung mitstimmen: Sie ist dann sechzehn. -/
theorem dora_volksabstimmung :
    VAbstG.Volksabstimmung.stimmberechtigt ⟨2027, 10, 10⟩ dora = true := by decide

end AustrianLawLean.Faelle.Volksbegehren
