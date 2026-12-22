# Kurzzeitvermietung der Eigentumswohnung

[← Alle Diagramme](diagramme.md)

Darf ich meine Eigentumswohnung kurzfristig vermieten, etwa über Airbnb? Der Baum gilt für **Wien**. Zuerst kommt das Haus (WEG), dann die Stadt (Bauordnung für Wien). Sie brauchen beides.

Wie alles hier ist es **keine Rechtsauskunft** (siehe [Haftungsausschluss](index.html#haftungsausschluss)).

So ist das Bild zu lesen:

* Kästen mit **einfachem Rand** sind Fragen. Steht darin ‚Trifft alles zu?‘, heißt ‚nein‘: Mindestens ein Punkt trifft nicht zu. ‚unbekannt‘ heißt: Kein Punkt ist verneint, aber mindestens einer ist nicht bekannt.
* Kästen mit **doppeltem Rand** sind Ergebnisse. Das Wort am Anfang nennt das Ergebnis:
  <span class="farbe besteht"></span> ERLAUBT, <span class="farbe bewilligung"></span> NUR MIT BEWILLIGUNG, <span class="farbe ausgeschlossen"></span> NICHT ERLAUBT,
  <span class="farbe offen"></span> OFFEN (das Modell entscheidet nicht), <span class="farbe ungeregelt"></span> NICHT ERFASST.

<!-- SVG:kurzzeitvermietung|Entscheidungsbaum zur kurzfristigen Vermietung einer Eigentumswohnung in Wien: zwei Fragen zum Ort und zum Haus, dann die Fragen der Bauordnung für Wien -->

**Ab 1. Jänner 2027** kommt die Registrierung im Wiener Register für Kurzzeitvermietungen dazu (bestehende Angebote bis 1. April 2027). Ortstaxe, Gewerberecht und Verwaltungsstrafen prüft das Modell nicht.

Mehr dazu, mit den Klauseln für den Vertrag: [Prüfung ‚Wohnungseigentumsvertrag‘](ausprobieren/wohnungseigentumsvertrag.html).

## Was bewiesen ist

Ab der Frage nach dem 10. November 2026 ist der Baum ein Wert in Lean. Aus ihm entstehen das Bild und eine Auswertung. Der Satz `AustrianLawLean.WrBO.DiagrammKurzzeitvermietung.baum_wie_erlaubnis` zeigt: Für jede Vermietung, auch mit unbekannten Angaben, liefert die Auswertung dasselbe wie die Prüffunktion `AustrianLawLean.WrBO.KurzfristigeVermietung.erlaubnis`. Der Satz `AustrianLawLean.WrBO.DiagrammKurzzeitvermietung.jede_antwort_hat_pfeil` zeigt, dass jede Antwort im Bild einen Pfeil zum richtigen nächsten Kasten hat.

Nicht bewiesen sind die ersten beiden Fragen (Wien; Zustimmung im Haus). Sie sind von Hand gesetzt. Nicht bewiesen ist auch, dass die Texte in den Kästen das Gesetz richtig wiedergeben.

Die drei Bedingungen der 90-Tage-Regel stehen in einem Kasten, nicht in drei Fragen nacheinander. Der Grund: Steht eine davon fest als verletzt, ist das entscheidend, auch wenn die anderen unbekannt sind.
