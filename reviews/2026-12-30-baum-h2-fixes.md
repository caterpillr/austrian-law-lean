# Thema H, Teil 2: Kinderbetreuungsgeld und Unterhaltsvorschuss, Review eingearbeitet

Grundlage: `reviews/2026-12-30-baum-h2-review.md` und die Vorgaben zur Nacharbeit. Normtexte am RIS gelesen.

## Punkte

* **K1-1:** behoben. Neue Definition `vorbehaltTage` mit `vorbehalt_91_bis_212` und `vorbehalt_bleibt_dem_anderen`; Kasten: 91 Tage bei 365, 212 bei 851.
* **K1-2:** behoben, auch im Modell. `Pruefung.einkommenZuHoch` heißt jetzt `gekuerzt umEuro` (§ 8a Abs 1, `kuerzung8a`); Erwerbstätigkeit und AMS-Geld werden beim einkommensabhängigen Geld vor der Höhe geprüft. `sonderleistungZusteht` schloss zu hohe Einkünfte ebenfalls aus und hat den Parameter nicht mehr. Allaussagen, `Faelle/EinKindKommt`, Bilder und Seite nachgezogen.
* **K1-3:** behoben. Frage nennt Anordnung im Strafverfahren, über 1 Monat, im Inland, „deshalb“, U-Haft.
* **K1-4:** behoben mit zwei Fragen (nicht festsetzbar; offensichtlich nichts zahlbar, nur klares Ja führt weg, `uvg_unfaehig_nur_klar`). 10 Ob 47/26y ganz gelesen: das Zumutbare zur Festsetzung ist vorher zu tun, steht im Kasten und auf der Seite.
* **K2-1:** behoben. Fristkasten nur bei Zustellung in den letzten 4 Wochen oder Unsicherheit (`kbg_bescheid_frist`); ein älterer Bescheid „gilt weiter“, die Prüfung läuft weiter.
* **K2-2:** behoben, ebenso beim Beschluss mit 14 Tagen ab Zustellung (`uvg_beschluss_frist`); Verweis auf Bild 6.
* **K2-3:** behoben. Kasten: Änderung sofort schriftlich der Kasse melden.
* **K2-4:** behoben. Kurz in den Fragen (Gehalt × 1,3, AMS × 1,15), genau auf der Seite.
* **K2-5:** behoben. Kästen und Seite: einkommensabhängiges Geld und Sonderleistung mindern den eigenen Unterhalt (§ 24e Satz 3).
* **K2-6:** behoben. Unterhalt beantragt, nichts oder vorläufig bis 100 Euro, netto höchstens 1 400 Euro im Monatsschnitt.
* **K2-7:** behoben („Gibt oder gab es“); `d-neu` mit Grenze 18. Geburtstag, `d-spaet` unverändert.
* **K2-8:** behoben. `hoechstbetrag2027` = 883,38 Euro, `staffel_2027` (310, 442, 575 Euro), `staffelbetrag_volle_euro`; Kästen und Seite zeigen 2026 und ab 2027.
* **K3-1:** behoben. Bis 15 % über den Grenzen trotzdem beantragen (9 890 und 20 700 Euro, aus dem Modell gerechnet).
* **K3-2:** behoben. Aufgabe bei der Post am letzten Tag genügt (§ 67 Abs 2 ASGG).
* **K3-3:** behoben, vorsichtiger: Säumnisklage nach 6 Monaten, vielleicht schon nach 3.
* **K3-4:** behoben, nur für den Irrtumsfall ohne Bescheid (10 ObS 13/13d ganz gelesen).
* **K3-5:** behoben („seit oder voraussichtlich 91 Tage“).
* **K3-6:** behoben („Sie und das Kind rechtmäßig hier?“).
* **K3-7:** behoben. „Nicht nur geringfügig“ in der Frage; „weiß nicht“ als Satz auf der Seite.
* **K3-8:** behoben. Familienzeitbonus mit 121 Tagen auf der Seite (§ 3 Abs 3 FamZeitbG am Text geprüft).
* **K3-9:** keine Änderung. Die Zeilen zu 14 Tagen (§ 26a) und 91 Tagen (§ 5a) stehen schon in `site/fristen.md` (aus `Alltagsfristen/Uebersicht.lean`).
* **K3-10:** behoben. Weitergewährung nicht bei wohl voller Zahlung oder fehlenden Voraussetzungen; Vollstreckung im Ausland in `g-exek`.
* **K3-11:** behoben. Vorschuss endet mit dem Monat des 18. Geburtstags; Wahl bei Haft nur bei schon laufendem Vorschuss (§ 7 Abs 2, 10 Ob 42/22g ganz gelesen).

## Anders als vorgeschlagen

* Das Bild zur Art ist in drei Bilder geteilt (Breite); neu `kbg-art-eae` und `kbg-art-sonder`, die Seite hat jetzt 10 Bilder.
* K3-3 und K3-4 enger formuliert, siehe oben.

## Gemeinsame Dateien

* `tools/DotExport.lean`: zwei Zeilen (`kbg-art-eae`, `kbg-art-sonder`), beide Teil 2.

## Prüfungen

* Betroffene Module gebaut (Lake, ein Job): ohne Fehler.
* `dot_export.sh`; fremde SVG-Änderungen zurückgesetzt. Alle geänderten Bilder unter 800 pt und als PNG angesehen.
* Mutation: `Kinderbetreuungsgeld` 28 gültig, 27 getötet; der Überlebende (`individuell` 0 → 1) ist gleichwertig. `hoechstbetrag2027` 2 von 2 getötet. Diagramm-Module: Überlebende sind nur getauschte Linkziele, Zahlen in `modellLage`, die die Schwellen nicht queren, und in `passt` unerreichbare Zweige.
* `alle.sh`: 69 Prüfungen ohne Befund, `stellen` 0 Fehler (218 Warnungen).
* `vorpruefung.py --gegen origin/main`: 2 Hinweise, `fristBaum` (Teil 1, dort begründet) und der Satzname `bezug_grenzen`, den es schon vorher gab.
* Kein Modul unter `Pruefungen/` geändert, daher keine Schnappschüsse.

## Zweifel und Ungeprüftes

* Beihilfe: § 9 Abs 3 schließt über 8 600 Euro aus, § 8a Abs 2 kürzt bis 15 % darüber nur. Der Rat „trotzdem beantragen“ ist eine Lesart.
* AMS-Geld schließt nach meiner Lesart auch die Sonderleistung aus („sämtliche anderen Voraussetzungen“, § 24d Abs 1).
* U-Haft folgt aus dem Wortlaut; dazu keine Entscheidung im Volltext gelesen.
* Ob beim Kinderbetreuungsgeld für die Säumnis 3 oder 6 Monate gelten, bleibt offen.
* Nur als Rechtssatz bekannt (vom Prüfer): RS0125664, RS0076267, RS0076273, RS0126325, RS0128665, RS0131102, RS0135229. Kein Kasten stützt sich allein darauf.
* Nicht geprüft: EU-Koordinierung, Vertriebene beim UVG, § 46 AußStrG neu.
* 855,16 Euro stehen weiter in `Faelle/Unterhaltsvorschuss`, `Fragen/Unterhaltsvorschuss` und `site/befunde.md`, jeweils ausdrücklich für 2026; nicht geändert.
* Nicht gelaufen: Gate, Vollbau, npm-Bau.

## Nachkontrolle durch den Koordinator

* Beihilfe: Die Kästen sagten bis 15 % über der Grenze fest „wird nur gekürzt“. § 9 Abs 3 schließt über 8 600 Euro aus, `KBGG/Beihilfe.lean` lässt das Verhältnis zu § 8a Abs 2 offen; jetzt „vielleicht wird nur gekürzt“, dazu ein Punkt auf der Seite.
* Haft: „bis 6 Monate Haft Wahl“ heißt jetzt „läuft er weiter“ (§ 7 Abs 2 UVG); die Seite sagt, dass das Gericht nach sechs Monaten von selbst umstellt.
* Reihenfolge der PRs: Dieser Teil kommt zuerst, weil die Seiten zu Scheidung und Obsorge auf den Unterhaltsvorschuss verlinken.
