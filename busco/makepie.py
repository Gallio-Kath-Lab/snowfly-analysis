import numpy as np
import matplotlib.pyplot as plt

# Sample data
sizes = np.array([1230, 112, 2, 23])  # Example sizes for the sectors
# sizes = np.array([1218, 109, 12, 28])  # Example sizes for the sectors


colors = ['cyan', 'lightskyblue', 'orange', 'red']  # Example colors for the sectors

total = sum(sizes)
labels = [f'{sizes[i]} ({sizes[i]/total*100:.2f}%)' for i in range(len(sizes))]  # Constructing labels with percentage and count

# Plotting the pie chart with specific colors
plt.figure(figsize=(8, 8))
plt.pie(sizes, labels=labels, colors=colors, autopct='', startangle=90, counterclock=False, textprops={'color': "w"})
plt.axis('equal')  # Equal aspect ratio ensures that pie is drawn as a circle.
plt.title('Assembly')
plt.legend()
# Save the figure as SVG
plt.savefig('assembly.svg', format='svg')

# Save the figure as PNG
plt.savefig('assembly.png', format='png')

plt.close()